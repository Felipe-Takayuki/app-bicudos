import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/models/pest_statistics.dart';
import '../../../../core/theme/app_palette.dart';

/// Resumo do monitoramento, no padrão dos KPIs do web: cartão claro com
/// rótulo em caixa alta (mono) e métricas grandes em JetBrains Mono.
class StatsOverviewCard extends StatelessWidget {
  final PestStatistics stats;
  final VoidCallback? onTap;

  const StatsOverviewCard({
    super.key,
    required this.stats,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final topPest = stats.topPest;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: context.pal.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: context.pal.border),
        boxShadow: context.pal.shadowSm,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'RESUMO DO MONITORAMENTO',
                        style: AppTheme.eyebrow(),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: context.pal.brandTint,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${stats.totalRecords} pontos',
                        style: TextStyle(
                          color: context.pal.brand,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                IntrinsicHeight(
                  child: Row(
                    children: [
                      _buildStatItem(context, 
                        title: 'Total de pragas',
                        value: '${stats.totalInsects}',
                      ),
                      VerticalDivider(width: 1, thickness: 1, color: context.pal.border),
                      _buildStatItem(context, 
                        title: 'Média / ponto',
                        value: stats.averagePerPoint.toStringAsFixed(1),
                      ),
                      VerticalDivider(width: 1, thickness: 1, color: context.pal.border),
                      _buildStatItem(context, 
                        title: 'Pico máximo',
                        value: '${stats.maxInsectsInSinglePoint}',
                        valueColor: context.pal.severityColor(stats.maxInsectsInSinglePoint),
                      ),
                    ],
                  ),
                ),
                if (topPest != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    decoration: BoxDecoration(
                      color: context.pal.well,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: context.pal.border),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: context.pal.gold,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Principal: ${topPest.key} (${topPest.value} un.)',
                            style: TextStyle(
                              color: context.pal.textSecondary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, {
    required String title,
    required String value,
    Color? valueColor,
  }) {
    return Expanded(
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: AppTheme.mono(size: 28, weight: FontWeight.w600, color: valueColor ?? context.pal.text)
                  .copyWith(height: 1.05),
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title.toUpperCase(),
              style: AppTheme.eyebrow().copyWith(fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
