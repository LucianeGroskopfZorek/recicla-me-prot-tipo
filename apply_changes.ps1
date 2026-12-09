from pathlib import Path
base = r'C:\Users\Cesar\Downloads\recicla-me-prot-tipo-main\recicla-me-prot-tipo-main\index.html'
out = r'C:\Users\Cesar\recicla-me-prot-tipo\index.html'
p = Path(base)
s = p.read_text(encoding='utf-8')

old = '    const BAIRROS = [\n      { id: "agua-verde", name: "Água Verde", routeIds: ["010"] },\n      { id: "alto-palmeira", name: "Alto da Palmeira", routeIds: ["008"] },\n      { id: "alto-tijuca", name: "Alto da Tijuca", routeIds: ["001"] },\n      { id: "boa-vista", name: "Boa Vista", routeIds: ["009"] },\n      { id: "campo-agua-verde", name: "Campo d\'Água Verde", routeIds: ["006", "007", "010"] },\n      { id: "centro", name: "Centro", routeIds: ["005", "009"] },\n      { id: "regiao-unc", name: "Região da UNC e ruas centrais", routeIds: ["004"] },\n      { id: "industrial", name: "Industrial", routeIds: ["003", "010"] },\n      { id: "jardim-esperanca", name: "Jardim Esperança", routeIds: ["001", "002"] },\n      { id: "santa-cruz", name: "Loteamento Santa Cruz / Estrada João Leandro", routeIds: ["002"] },\n      { id: "marcilio-dias", name: "Marcílio Dias", routeIds: ["001"] },\n      { id: "piedade", name: "Piedade", routeIds: ["008"] },\n      { id: "sossego", name: "Sossego", routeIds: ["003"] },\n      { id: "tricolin", name: "Tricolin", routeIds: ["003"] },\n    ];'
new = '''    // ---------- COLETA SELETIVA URBANA (101 A 110) ----------
    const ROTEIROS_SELETIVA = [
      { id: "101", locais: ["Jardim Esperança", "Alto da Tijuca"], horario: "5h às 18h", dias: ["Seg"] },
      { id: "102", locais: ["Lot. Santa Cruz", "Av. Senador Ivo D'Aquino"], horario: "5h às 18h", dias: ["Seg"] },
      { id: "103", locais: ["Sossego", "Industrial 1", "Tricolin"], horario: "5h às 18h", dias: ["Ter"] },
      { id: "104", locais: ["Piedade"], horario: "5h às 18h", dias: ["Ter"] },
      { id: "105", locais: ["Alto das Palmeiras", "Boa Vista", "Subestação"], horario: "5h às 18h", dias: ["Qua"] },
      { id: "106", locais: ["Água Verde", "Vila Militar", "São Marcos", "Cohab 2"], horario: "5h às 18h", dias: ["Qua"] },
      { id: "107", locais: ["Centro"], horario: "5h às 18h", dias: ["Qui"] },
      { id: "108", locais: ["Marcílio Dias"], horario: "5h às 18h", dias: ["Qui"] },
      { id: "109", locais: ["Campo d'Água Verde parcial", "Industrial 2"], horario: "5h às 18h", dias: ["Sex"] },
      { id: "110", locais: ["Campo d'Água Verde parcial"], horario: "5h às 18h", dias: ["Sex"] },
    ];

    const BAIRROS = [
      { id: "agua-verde", name: "Água Verde", routeIds: ["010"], searchAliases: "Vila Militar São Marcos Cohab 2", seletivaByRoute: { "010": ["106"] } },
      { id: "alto-palmeira", name: "Alto da Palmeira", routeIds: ["008"], searchAliases: "Alto das Palmeiras Subestação", seletivaByRoute: { "008": ["105"] } },
      { id: "alto-tijuca", name: "Alto da Tijuca", routeIds: ["001"], seletivaByRoute: { "001": ["101"] } },
      { id: "boa-vista", name: "Boa Vista", routeIds: ["009"], searchAliases: "Subestação", seletivaByRoute: { "009": ["105"] } },
      { id: "campo-agua-verde", name: "Campo d'Água Verde", routeIds: ["006", "007", "010"], seletivaByRoute: { "006": ["110"], "007": ["109"], "010": ["109"] } },
      { id: "centro", name: "Centro", routeIds: ["005", "009"], seletivaByRoute: { "005": ["107"], "009": ["107", "105"] } },
      { id: "regiao-unc", name: "Região da UNC e ruas centrais", routeIds: ["004"], seletivaByRoute: { "004": ["107"] } },
      { id: "industrial", name: "Industrial", routeIds: ["003", "010"], searchAliases: "Industrial 1 Industrial 2", seletivaByRoute: { "003": ["103"], "010": ["109"] } },
      { id: "jardim-esperanca", name: "Jardim Esperança", routeIds: ["001", "002"], seletivaByRoute: { "001": ["101"], "002": ["102"] } },
      { id: "santa-cruz", name: "Loteamento Santa Cruz / Estrada João Leandro", routeIds: ["002"], searchAliases: "Av. Senador Ivo D'Aquino", seletivaByRoute: { "002": ["102"] } },
      { id: "marcilio-dias", name: "Marcílio Dias", routeIds: ["001"], seletivaByRoute: { "001": ["108"] } },
      { id: "piedade", name: "Piedade", routeIds: ["008"], seletivaByRoute: { "008": ["104"] } },
      { id: "sossego", name: "Sossego", routeIds: ["003"], seletivaByRoute: { "003": ["103"] } },
      { id: "tricolin", name: "Tricolin", routeIds: ["003"], seletivaByRoute: { "003": ["103"] } },
    ];

    function getSeletivaForSelection(bairroId, routeId) {
      const bairro = BAIRROS.find((b) => b.id === bairroId);
      const selIds = bairro?.seletivaByRoute?.[routeId] || Object.values(bairro?.seletivaByRoute || {})[0] || [];
      return selIds.map((id) => ROTEIROS_SELETIVA.find((r) => r.id === id)).filter(Boolean);
    }

    function getAnyRoteiroInfo(id) {
      return ROTEIROS.find((r) => r.id === id) || ROTEIROS_SELETIVA.find((r) => r.id === id) || null;
    }'''
assert old in s
s = s.replace(old, new)

# search aliases
s = s.replace('normalizeSearch(b.name).includes(q)', 'normalizeSearch(b.name).includes(q) ||\n          normalizeSearch(b.searchAliases).includes(q)', 1)

# cadastro summary
old = '''      const comumLine = `Lixo comum: ${dias}, ${turno}`;
      return comumLine;'''
new = '''      const comumLine = `Lixo comum: ${dias}, ${turno}`;
      if (!seletivaList || seletivaList.length === 0) return comumLine;
      const selDays = [...new Set(seletivaList.flatMap((s) => s.dias))];
      return `${comumLine} · Seletiva: ${formatDaysLong(selDays).toLowerCase()}, das 5h às 18h`;'''
s = s.replace(old, new)

# collection card
start = s.index('    function CollectionResultCards')
end = s.index('\n    function App()', start)
newcard = '''    function CollectionResultCards({ roteiro, bairroId }) {
      if (!roteiro) return null;
      const seletivaRoutes = getSeletivaForSelection(bairroId, roteiro.id);
      const seletivaDays = [...new Set(seletivaRoutes.flatMap((r) => r.dias))];
      return (
        <div className="space-y-4">
          <div className="rounded-2xl p-5 border border-[var(--common-border)] bg-[var(--common-bg)] space-y-2 transition-colors">
            <div className="flex items-center gap-2 text-[var(--common-text)]"><Icon name="trash" className="w-5 h-5 shrink-0" /><p className="text-[16px] leading-[24px] font-semibold">Lixo comum</p></div>
            <p className="text-[16px] leading-[24px] font-semibold text-[var(--text)]">{formatDaysLong(roteiro.diasLixoComum)}</p>
            <p className={CAPTION_CLS}>{formatFaixaLabel(roteiro.faixa)}</p>
          </div>
          <div className="rounded-2xl p-5 border border-[var(--brand)] bg-[var(--brand-soft)] space-y-2 transition-colors">
            <div className="flex items-center gap-2 text-[var(--brand-text)]"><Icon name="recycle" className="w-5 h-5 shrink-0" /><p className="text-[16px] leading-[24px] font-semibold">Coleta seletiva</p></div>
            {seletivaRoutes.length > 0 ? (
              <>
                <p className="text-[16px] leading-[24px] font-semibold text-[var(--text)]">{formatDaysLong(seletivaDays)}</p>
                <p className={CAPTION_CLS}>Das 5h às 18h · Papel, plástico, vidro e metal limpos</p>
                {seletivaRoutes.map((sr) => <p key={sr.id} className={CAPTION_CLS}>{formatDaysLong(sr.dias)}: {sr.locais.join(", ")}</p>)}
              </>
            ) : <p className={CAPTION_CLS}>Papel, plástico, vidro e metal limpos</p>}
          </div>
        </div>
      );
    }
'''
s = s[:start] + newcard + s[end+1:]

# routes: add collection types and third route
s = s.replace('        title: "Rota da manhã — Lixo comum (05:00 às 14:00)",','        title: "Rota da manhã — Lixo comum (05:00 às 14:00)",\n        collectionType: "lixo comum",',1)
s = s.replace('        title: "Rota da tarde — Lixo comum (15:00 às 23:45)",','        title: "Rota da tarde — Lixo comum (15:00 às 23:45)",\n        collectionType: "lixo comum",',1)
needle = '''      },
    ];

    const INITIAL_LOGS'''
third = '''      },
      {
        id: "rota-seletiva",
        title: "Rota da coleta seletiva — Recicláveis (05:00 às 18:00)",
        collectionType: "coleta seletiva",
        stops: [
          { routeId: "101", status: "pendente" }, { routeId: "102", status: "pendente" },
          { routeId: "103", status: "pendente" }, { routeId: "104", status: "pendente" },
          { routeId: "105", status: "pendente" }, { routeId: "106", status: "pendente" },
          { routeId: "107", status: "pendente" }, { routeId: "108", status: "pendente" },
          { routeId: "109", status: "pendente" }, { routeId: "110", status: "pendente" },
        ],
      },
    ];

    const INITIAL_LOGS'''
assert needle in s
s = s.replace(needle, third, 1)

# day matching and saturday button
old = '''      const dayMatchingEntries = (() => {
        const list = [];
        BAIRROS.forEach((bairro) => {
          bairro.routeIds.forEach((rId) => {
            const r = ROTEIROS.find((item) => item.id === rId);
            if (!r) return;
            const days = dayFilterType === "comum" ? r.diasLixoComum : r.diasColetaSeletiva;
            if (days && days.includes(dayFilterWeekday)) {
              list.push({
                key: `${bairro.id}-${r.id}`,
                bairroId: bairro.id,
                bairroName: bairro.name,
                routeId: r.id,
                faixa: r.faixa,
                locais: r.locais,
                hasMultipleInBairro: bairro.routeIds.length > 1,
              });
            }
          });
        });
        return list.sort((a, b) => a.bairroName.localeCompare(b.bairroName, "pt-BR"));
      })();'''
new = '''      const dayMatchingEntries = (() => {
        const list = [];
        if (dayFilterType === "comum") {
          BAIRROS.forEach((bairro) => bairro.routeIds.forEach((rId) => {
            const r = ROTEIROS.find((item) => item.id === rId);
            if (r?.diasLixoComum?.includes(dayFilterWeekday)) list.push({ key: `${bairro.id}-${r.id}`, bairroId: bairro.id, bairroName: bairro.name, routeId: r.id, subtitle: formatFaixaLabel(r.faixa), locais: r.locais, showLocais: bairro.routeIds.length > 1 });
          }));
        } else {
          BAIRROS.forEach((bairro) => {
            const seen = new Set();
            Object.entries(bairro.seletivaByRoute || {}).forEach(([comumId, ids]) => ids.forEach((selId) => {
              if (seen.has(selId)) return;
              const sr = ROTEIROS_SELETIVA.find((item) => item.id === selId);
              if (sr?.dias.includes(dayFilterWeekday)) { seen.add(selId); list.push({ key: `${bairro.id}-sel-${sr.id}`, bairroId: bairro.id, bairroName: bairro.name, routeId: comumId, subtitle: `Das ${sr.horario}`, locais: sr.locais, showLocais: true }); }
            }));
          });
        }
        return list.sort((a, b) => a.bairroName.localeCompare(b.bairroName, "pt-BR"));
      })();'''
assert old in s
s = s.replace(old, new)
s = s.replace('onClick={() => setDayFilterType("seletiva")}', 'onClick={() => { setDayFilterType("seletiva"); if (dayFilterWeekday === "Sáb") setDayFilterWeekday("Seg"); }}', 1)

# remove old no cadastro and update Saturday message
s = s.replace('Os dias da coleta seletiva ainda serão cadastrados.', 'Não há coleta seletiva aos sábados.')

# passenger cards already passed in baseline calls: ensure bairroId props
s = s.replace('<CollectionResultCards roteiro={selectedDiasRoteiro} />', '<CollectionResultCards roteiro={selectedDiasRoteiro} bairroId={diasBairroId} />')
s = s.replace('<CollectionResultCards roteiro={dayResultRoteiro} />', '<CollectionResultCards roteiro={dayResultRoteiro} bairroId={dayResultBairro?.id} />')

# handle local getAny is not needed, global function exists

# manager/driver card and table can be baseline enhanced separately by insertion

# Fix shuffle syntax if present
s = s.replace('[copy[i], copy[j] = [copy[j], copy[i]];', '[copy[i], copy[j]] = [copy[j], copy[i]];')

Path(out).write_text(s, encoding='utf-8')
print('done', len(s))
