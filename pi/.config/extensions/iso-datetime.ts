/**
 * ISO Datetime Tool - fetch correct time and date in ISO format
 */

import { type ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { Type, Static } from "typebox";

const parameters = Type.Object({
  hours: Type.Optional(Type.Number({ description: "offset by hours" })),
  days: Type.Optional(Type.Number({ description: "offset by days" })),
  months: Type.Optional(Type.Number({ description: "offset by months"})),
})

type Params = Static<typeof parameters>;

export default function (pi: ExtensionAPI) {
  pi.registerTool({
    name: "datetime",
    label: "exact ISO Datetime in UTC",
    description: "Returns exact ISO Datetime in UTC",
    parameters,
    async execute(toolCallId: unknown, params: Params, signal: unknown, onUpdate: unknown, ctx: unknown) {
      const now = new Date();

      if (params.months != null) now.setUTCMonth(now.getUTCMonth() + params.months);
      if (params.days != null) now.setUTCDate(now.getUTCDate() + params.days)
      if (params.hours != null) now.setUTCHours(now.getUTCHours() + params.hours)

      return {
        content: [{ type: "text", text: now.toISOString() }],
        details: {},
      };
    },
  });
}
