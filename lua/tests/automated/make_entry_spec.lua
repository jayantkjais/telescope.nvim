local make_entry = require "telescope.make_entry"

describe("gen_from_apropos", function()
  local entry = make_entry.gen_from_apropos { sections = { "ALL" } }

  it("searches every displayed name but opens the first command", function()
    local result = entry "pclose(3), popen(3)      - process I/O"
    assert.are.equal("pclose(3), popen(3)", result.ordinal)
    assert.are.equal("pclose", result.value)
    assert.are.equal("3", result.section)
    assert.are.equal("process I/O", result.description)
  end)

  it("keeps aliases sharing a section searchable", function()
    local result = entry "alacritty, Alacritty (1) - a terminal emulator"
    assert.are.equal("alacritty, Alacritty (1)", result.ordinal)
    assert.are.equal("alacritty", result.value)
  end)

  it("ignores non-entries and unrequested sections", function()
    local section_one = make_entry.gen_from_apropos { sections = { "1" } }
    assert.is_nil(section_one "popen (3) - process I/O")
    assert.is_nil(section_one "nothing appropriate")
    assert.are.equal("ls", section_one("ls (1) - list files").value)
  end)
end)
