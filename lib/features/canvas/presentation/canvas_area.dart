/// Main canvas area for visual editing.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/widget_types.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data_models/widget_node.dart';
import '../../../providers/project_provider.dart';
import '../../../providers/selection_provider.dart';
import '../state/canvas_provider.dart';
import '../state/canvas_transformation_provider.dart';
import '../domain/node_interaction_handler.dart';
import 'canvas_grid.dart';
import 'canvas_node_renderer.dart';
import 'snap_guides.dart';
import 'resize_handles.dart';

class CanvasArea extends ConsumerStatefulWidget {
  const CanvasArea({super.key});

  @override
  ConsumerState<CanvasArea> createState() => _CanvasAreaState();
}

class _CanvasAreaState extends ConsumerState<CanvasArea> {
  final _transformationController = TransformationController();

  @override
  void initState() {
    super.initState();
    _transformationController.addListener(_onTransformChanged);
  }

  @override
  void dispose() {
    _transformationController.removeListener(_onTransformChanged);
    _transformationController.dispose();
    super.dispose();
  }

  void _onTransformChanged() {
    final matrix = _transformationController.value;
    final scale = matrix.getMaxScaleOnAxis();
    final offset = Offset(matrix.getTranslation().x, matrix.getTranslation().y);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(canvasTransformationProvider.notifier).state = 
            ref.read(canvasTransformationProvider).copyWith(scale: scale, offset: offset);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = ref.watch(activeScreenProvider);
    final selectedNodeId = ref.watch(selectedNodeIdProvider);
    final transform = ref.watch(canvasTransformationProvider);
    final interaction = ref.watch(canvasInteractionProvider);

    if (screen == null) {
      return Container(
        color: AppTheme.canvasBackground,
        child: const Center(child: Text('No active screen')),
      );
    }

    return Container(
      color: AppTheme.canvasBackground,
      child: ClipRect(
        child: InteractiveViewer(
          transformationController: _transformationController,
          boundaryMargin: const EdgeInsets.all(1000),
          minScale: AppConstants.minZoom,
          maxScale: AppConstants.maxZoom,
          panEnabled: true,
          scaleEnabled: true,
          child: DragTarget<WidgetType>(
            onAcceptWithDetails: (details) => _onWidgetDropped(details, screen),
            builder: (context, candidateData, rejectedData) {
              return Stack(
                children: [
                  CustomPaint(
                    size: Size.infinite,
                    painter: CanvasGridPainter(
                      scale: transform.scale,
                      offset: transform.offset,
                    ),
                  ),

                  ...screen.nodesInRenderOrder.map((node) {
                    final isSelected = node.id == selectedNodeId;
                    return CanvasNodeRenderer(
                      node: node,
                      isSelected: isSelected,
                      onTap: () => _onNodeTap(node.id),
                      onDragStart: (localPos) => _onNodeDragStart(node.id, localPos),
                      onDragUpdate: (delta) => _onNodeDragUpdate(node.id, delta),
                      onDragEnd: () => _onNodeDragEnd(node.id),
                    );
                  }),

                  if (interaction.isDragging)
                    SnapGuidesOverlay(guides: const []),

                  if (selectedNodeId != null)
                    _buildResizeHandles(selectedNodeId, screen),

                  if (candidateData.isNotEmpty)
                    Container(
                      color: AppTheme.accent.withOpacity(0.1),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppTheme.accent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Drop here',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildResizeHandles(String nodeId, dynamic screen) {
    final node = screen.getNode(nodeId);
    if (node == null) return const SizedBox.shrink();

    return ResizeHandles(
      nodeBounds: node.bounds,
      onResizeStart: (handle) => _onResizeStart(nodeId),
      onResizeUpdate: (delta) => _onResizeUpdate(nodeId, delta),
      onResizeEnd: () => _onResizeEnd(nodeId),
    );
  }

  void _onWidgetDropped(DragTargetDetails<WidgetType> details, dynamic screen) {
    final renderBox = context.findRenderObject() as RenderBox;
    final localPosition = renderBox.globalToLocal(details.offset);

    final transform = ref.read(canvasTransformationProvider);
    final canvasPosition = transform.localToCanvas(localPosition);

    final node = WidgetNode.create(
      type: details.data,
      position: Offset(
        canvasPosition.dx - 50,
        canvasPosition.dy - 25,
      ),
      size: const Size(100, 50),
    );

    ref.read(designModelProvider.notifier).addNode(node);
  }

  void _onNodeTap(String nodeId) {
    ref.read(selectedNodeIdProvider.notifier).state = nodeId;
  }

  void _onNodeDragStart(String nodeId, Offset localPosition) {
    final handler = NodeDragHandler(ref, nodeId);
    handler.onDragStart(localPosition);
  }

  void _onNodeDragUpdate(String nodeId, Offset delta) {}

  void _onNodeDragEnd(String nodeId) {
    final handler = NodeDragHandler(ref, nodeId);
    handler.onDragEnd();
  }

  void _onResizeStart(String nodeId) {
    final handler = NodeResizeHandler(ref, nodeId);
    handler.onResizeStart(Offset.zero);
  }

  void _onResizeUpdate(String nodeId, Offset delta) {
    final handler = NodeResizeHandler(ref, nodeId);
    handler.onResizeUpdate(delta);
  }

  void _onResizeEnd(String nodeId) {
    final handler = NodeResizeHandler(ref, nodeId);
    handler.onResizeEnd();
  }
}
