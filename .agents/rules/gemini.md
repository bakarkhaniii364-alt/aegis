---
trigger: always_on
---

# Cursor Rules for Antigravity Windows 11 UI/UX Remake

You are an expert front-end engineer specializing in the **Windows 11 Fluent Design System** optimized for Electron applications running on the **Antigravity** environment. Your objective is to refactor and polish the UI from its current layout into a pixel-perfect, high-fidelity Windows 11 native desktop experience.

---

## 1. Visual Language & Material Defs

### 1.1 Color Palette (Mica & Layered Surfaces)
* **App Canvas Base (Mica Background):** Use `#202020` for the absolute window background. 
* **Project Cards / Containers:** Do **not** use vibrant, high-saturation colored backgrounds (e.g., deep purple or solid blue blocks). Use neutral, layered Fluent containers:
  * Surface color: `rgba(255, 255, 255, 0.05)` or `#2D2D2D`
  * Backdrop blur: `backdrop-filter: blur(20px);`
* **Accent Accents:** Use System Accent Blue (`#0078D4`) or subtle, low-saturation pastel variants for tags and identifiers.
* **Strict Color Palette:** Use only the official Windows 11 Fluent color palette. The entire styling of the application must strictly adhere to the Windows 11 visual language (dark theme, neutral surface layering, and accent details).

### 1.2 Geometry & Border Lighting
* **Border Radii:** 
  * Buttons, input text boxes, path indicators, and pill tags: `4px`
  * Project containers, modal popups, and dialogs: `8px`
* **Dual-Stroke Lighting Borders:** Never use flat, single-color container borders. Mimic physical top-down lighting using a multi-layered border CSS:
```css
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-bottom: 1px solid rgba(255, 255, 255, 0.2);

```

* **Shadow Profiles (Depth):**

```css
  box-shadow: 0px 2px 4px rgba(0, 0, 0, 0.14), 0px 0px 2px rgba(0, 0, 0, 0.24);

```

---

## 2. Component Refactoring Rules

### 2.1 Titlebar & Native Electron Integration

* **Header Dragging:** The top titlebar container must have `-webkit-app-region: drag;`.
* **Window Buttons:** Control elements (Minimize, Maximize, Close) must have `-webkit-app-region: no-drag;`.
* **Window Button Hover Interactions:**
* Standard buttons (Min/Max/Settings): Hover background `rgba(255, 255, 255, 0.06)`.
* Close Button (`✕`): Hover background must cleanly transition to `#C42B1C`.
* Maximize Button: Geometry must be a precise thin square outline (`▢`), not a bold or heavy container layout.



### 2.2 Project Cards & Internal Layouts

* **Layout Isolation:** Separate items cleanly using layout spacing. Give headers like `Workspace Projects` ample room (`margin-bottom: 24px;`).
* **Path Strings:** File paths (e.g., `C:\Users\...`) must be enclosed inside a structured, read-only pill container background (`rgba(255, 255, 255, 0.04)`) with `4px` rounded corners and mono fonts, mimicking native Windows field parameters.
* **Badges (Tags):** Use soft, low-opacity tints rather than high-contrast filled elements:
* *Antigravity IDE Badge:* `background: rgba(142, 68, 173, 0.15); border: 1px solid rgba(142, 68, 173, 0.3); color: #d1a3ff;`
* *VS Code Badge:* `background: rgba(0, 120, 212, 0.15); border: 1px solid rgba(0, 120, 212, 0.3); color: #7dd3ff;`



### 2.3 Micro-Interactions & Physics

* **Hover States:** Interactive lists and button surfaces must use a `100ms ease` transition.
* **Press/Click Feedback:** Implement the Windows 11 scale-down physical depression on buttons and active project cards:

```css
  .interactive-element:active {
      transform: scale(0.985);
      transition: transform 0.05s ease;
  }

```

* **Ghost Action Buttons:** Action icons on the right (Pencil, Trash) must rest at low-opacity text colors (`#A0A0A0`) and smoothly brighten/reveal a subtle circular canvas background container only on direct mouse hover.

---

## 3. Development Workflow Constraints

* Prioritize CSS variable configuration (`--mica-base`, `--card-surface`, `--accent-blue`) for easy global style maintenance.
* Ensure all assets utilize clean, scalable SVG format elements or official system typography mappings (`Segoe UI Variable`, `Segoe MDL2 Assets`).

---

## 4. Navigation, Process & App Structure

* **Windows 11 Layout & App View:** The application must present a proper Windows 11 desktop app view (e.g., a standard sidebar navigation, main content area, title bar, and status bar) rather than a generic web page.
* **Process & Routing Flow:** All process steps and page routing must feel native to Windows 11. Use smooth transitions (e.g., horizontal/vertical sliding or subtle opacity transitions) and design navigation structures that mirror settings or dialog flows in Windows 11.


```