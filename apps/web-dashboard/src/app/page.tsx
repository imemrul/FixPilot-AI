import { designPreview } from "./design-preview";

export default function HomePage() {
  return (
    <main>
      <h1>FixPilot AI</h1>
      <p>{designPreview.hero}</p>
      <ul>
        {designPreview.sections.map((section) => (
          <li key={section}>{section}</li>
        ))}
      </ul>
    </main>
  );
}

