type Props = {
  value: string;
  onChange: (value: string) => void;
};

export function SearchInput({ value, onChange }: Props) {
  return (
    <label className="search-label">
      <span className="visually-hidden">Search products</span>
      <input
        type="search"
        placeholder="Search products…"
        value={value}
        onChange={(e) => onChange(e.target.value)}
        data-testid="search-input"
      />
    </label>
  );
}
