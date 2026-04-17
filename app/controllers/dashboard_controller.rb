# frozen_string_literal: true

class DashboardController < InertiaController
  def index
    render inertia: {
      generated_at: Time.current.strftime("%d %b %Y %H:%M %Z"),
      stats: [
        { label: "Active pilots", value: "12", change: "+3 this week", tone: "success" },
        { label: "Release confidence", value: "94%", change: "Ready for Tuesday", tone: "info" },
        { label: "Blocked tasks", value: "4", change: "2 awaiting design sign-off", tone: "warning" },
        { label: "Automation coverage", value: "81%", change: "Up from 73%", tone: "success" },
      ],
      workstreams: [
        {
          name: "Onboarding revamp",
          owner: "Product systems",
          progress: 78,
          summary: "New account provisioning, seat rules, and welcome flows are wired end to end.",
        },
        {
          name: "Billing reliability",
          owner: "Platform",
          progress: 62,
          summary: "Retry logic and invoice previews are in review with support tooling queued behind it.",
        },
        {
          name: "Mobile parity",
          owner: "Experience",
          progress: 89,
          summary: "The final QA sweep is focused on search, notifications, and tablet navigation states.",
        },
      ],
      teammates: [
        { name: "Maya Patel", role: "Product lead", avatar: "https://i.pravatar.cc/96?img=32" },
        { name: "Jordan Lee", role: "Rails engineer", avatar: "https://i.pravatar.cc/96?img=15" },
        { name: "Aisha Khan", role: "Design systems", avatar: "https://i.pravatar.cc/96?img=47" },
        { name: "Theo Brooks", role: "QA lead", avatar: "https://i.pravatar.cc/96?img=52" },
      ],
      releases: [
        { release: "Workspace search", owner: "Jordan", status: "Ready", cutover: "22 Apr" },
        { release: "Usage alerts", owner: "Maya", status: "Review", cutover: "24 Apr" },
        { release: "Invoice retries", owner: "Theo", status: "QA", cutover: "25 Apr" },
        { release: "Regional settings", owner: "Aisha", status: "Design", cutover: "29 Apr" },
        { release: "Mobile approvals", owner: "Jordan", status: "Ready", cutover: "30 Apr" },
        { release: "Seat templates", owner: "Maya", status: "Blocked", cutover: "02 May" },
      ],
    }
  end
end
