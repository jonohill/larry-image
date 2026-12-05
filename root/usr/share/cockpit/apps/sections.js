"use strict";

// One section per app, with a tile per page inside it. The section heading
// links to the app's home.
// path: where the Cockpit tunnel routes the page on this hostname.
// port: where the app listens on the tailnet.
const SECTIONS = [
    {
        name: "Grafana", icon: "grafana.svg", path: "/grafana/", port: 3000,
        pages: [
            { name: "Media", icon: "media.svg", path: "/grafana/d/media" },
        ],
    },
];
