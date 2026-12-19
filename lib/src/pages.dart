import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

import 'models.dart';
import 'theme.dart';
import 'widgets.dart';

Widget sectionPage(WorkspaceSection section) {
  return switch (section) {
    WorkspaceSection.home => const HomePage(),
    WorkspaceSection.cases => const CasesPage(),
    WorkspaceSection.ai => const AiPage(),
    WorkspaceSection.laws => const LawsPage(),
    WorkspaceSection.mine => const MinePage(),
  };
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: '早上好，律师',
      action: const AddButton(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionCard(
            title: '今天',
            child: Column(
              children: const [
                _TimelineRow(
                  time: '09:30',
                  title: '客户沟通：星河科技合同审查',
                  detail: '会议 · 会议室 A',
                ),
                _TimelineRow(
                  time: '14:00',
                  title: '提交答辩状',
                  detail: '待办 · 案件 2026-018',
                ),
                _TimelineRow(
                  time: '16:30',
                  title: 'AI 文书复核',
                  detail: '提醒 · 3 个待确认提案',
                ),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  label: '进行中案件',
                  value: '12',
                  detail: '+2 本周',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(label: '待办事项', value: '08', detail: '2 个逾期'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SectionCard(
            title: '最近案件',
            child: Column(
              children: const [
                ListRow(
                  title: Text('星河科技 · 合同纠纷'),
                  subtitle: Text('立案阶段 · 最近更新 10 分钟前'),
                  trailing: Text('进行中'),
                ),
                ListRow(
                  title: Text('林某 · 劳动争议'),
                  subtitle: Text('证据整理 · 最近更新 昨天'),
                  trailing: Text('待处理'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CasesPage extends StatelessWidget {
  const CasesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: '案件',
      action: const AddButton(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _SearchBar(hint: '搜索案件、客户或案由'),
          const SizedBox(height: 18),
          SectionCard(
            title: '案件管理',
            child: _MenuGrid(items: ['全部案件', '进行中', '待处理', '已归档']),
          ),
          SectionCard(
            title: '客户管理',
            child: _MenuGrid(items: ['客户档案', '新增客户', '联系人', '客户检索']),
          ),
          SectionCard(
            title: '日程待办',
            child: _MenuGrid(items: ['日历视图', '待办清单', '逾期事项', '团队协作']),
          ),
          SectionCard(
            title: '财务管理',
            child: _MenuGrid(items: ['财务流水', '账单管理', '收款记录', '费用计算']),
          ),
        ],
      ),
    );
  }
}

class AiPage extends StatelessWidget {
  const AiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'AI 工作台',
      action: const AddButton(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionCard(
            title: '最近会话',
            child: Column(
              children: const [
                ListRow(
                  title: Text('合同风险初筛'),
                  subtitle: Text('星河科技 · 12 分钟前'),
                  trailing: Text('已完成'),
                ),
                ListRow(
                  title: Text('答辩状结构建议'),
                  subtitle: Text('林某劳动争议 · 昨天'),
                  trailing: Text('待复核'),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'AI 配置',
            child: _MenuGrid(items: ['DeepSeek 配置', '联网搜索', '文档外发设置', '模型偏好']),
          ),
          SectionCard(
            title: 'AI 记忆 / MCP / Skills',
            child: _MenuGrid(items: ['AI 记忆', 'MCP 工具', 'Skills 技能', '运行记录']),
          ),
        ],
      ),
    );
  }
}

class LawsPage extends StatelessWidget {
  const LawsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: '法规与知识',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _SearchBar(hint: '搜索法规、条文、案由'),
          const SizedBox(height: 18),
          SectionCard(
            title: '法规导航',
            child: _MenuGrid(items: ['法律法规', '司法解释', '地方规范', '我的收藏']),
          ),
          SectionCard(
            title: '法律资讯',
            child: _MenuGrid(items: ['最新资讯', '行业动态', '专题解读', '订阅管理']),
          ),
          SectionCard(
            title: '文书模板',
            child: _MenuGrid(items: ['常用模板', '我的模板', '最近使用', '模板搜索']),
          ),
          SectionCard(
            title: '法律工具箱',
            child: _MenuGrid(items: ['诉讼费计算', '保全费计算', '迟延履行利息', '利益冲突检索']),
          ),
        ],
      ),
    );
  }
}

class MinePage extends StatelessWidget {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: '我的',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionCard(
            title: '账户',
            child: const ListRow(
              title: Text('系统管理员'),
              subtitle: Text('admin@example.com'),
              trailing: Text('个人资料'),
            ),
          ),
          SectionCard(
            title: '邮箱',
            child: _MenuGrid(items: ['邮箱配置', '收件箱', '邮件草稿', '已发送邮件']),
          ),
          SectionCard(
            title: '常用导航',
            child: _MenuGrid(items: ['收藏案件', '最近访问', '法规收藏', '模板收藏']),
          ),
          SectionCard(
            title: '工具箱',
            child: _MenuGrid(items: ['利益冲突检索', '文档扫描', '导出中心', '备份与恢复']),
          ),
          SectionCard(
            title: '设置',
            child: _MenuGrid(items: ['通知设置', '隐私与安全', '外观设置', '关于 Juriona']),
          ),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.time,
    required this.title,
    required this.detail,
  });
  final String time;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return ListRow(
      leading: Text(
        time,
        style: const TextStyle(color: jurionaGold, fontWeight: FontWeight.w700),
      ),
      title: Text(title),
      subtitle: Text(detail),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.detail,
  });
  final String label;
  final String value;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      padding: const EdgeInsets.all(18),
      fill: const Color(0xFFFFFFFF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
          ),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              color: jurionaNavy,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            detail,
            style: const TextStyle(color: jurionaGold, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.hint});
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Card(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      fill: const Color(0xFFFFFFFF),
      child: Row(
        children: [
          const Icon(
            IconData(0xe8b6, fontFamily: 'MaterialIcons'),
            color: Color(0xFF64748B),
          ),
          const SizedBox(width: 12),
          Text(hint, style: const TextStyle(color: Color(0xFF94A3B8))),
        ],
      ),
    );
  }
}

class _MenuGrid extends StatelessWidget {
  const _MenuGrid({required this.items});
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final item in items)
          SizedBox(
            width: 145,
            child: Card(
              onPressed: () {},
              padding: const EdgeInsets.all(14),
              child: Text(item, style: const TextStyle(color: jurionaNavy)),
            ),
          ),
      ],
    );
  }
}
