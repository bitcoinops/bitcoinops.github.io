---
permalink: /en/tools/calc-size/
title: "Transaction size calculator"
layout: page
breadcrumbs: false

size:
  ## Overhead
  nversion: 4
  nin: 1
  nout: 1
  marker_and_flag: 0.5
  nlocktime: 4

  ## Input
  outpoint: 36
  scriptsig_length_small: 1
  scriptsig_length_big: 3
  p2pkh_ss: 107   # 1 + 72 + 1 + 33
  p2sh23_ss: 254  # 1 + 1 + 72 + 1 + 72 + 1 + 1 + (1 + 1 + 33 + 1 + 33 + 1 + 33 + 1 + 1)
  nsequence: 4
  empty_witness: 0.25  # 1/4, zero witness items for a legacy input
  p2wpkh_witness: 27  # (1 + 73 + 34)/4
  p2wsh23_witness: 63.5  # (1 + 1 + 73 + 73 + 106)/4
  p2tr_witness: 16.5  # (1 + 65)/4

  ## Output
  nvalue: 8
  scriptpubkey_length: 1
  p2pkh_spk: 25  # 1 + 1 + 1 + 20 + 1 + 1
  p2wpkh_spk: 22 # 1 + 1 + 20
  p2sh23_spk: 23 # 1 + 1 + 20 + 1
  p2wsh23_spk: 34 # 1 + 1 + 32
  p2tr_spk: 34 # 1 + 1 + 32

  ## Common elements
  ecdsa_pubkey: 33
  ecdsa_signature: 72
  ecdsa_signature_low_r: 71
  schnorr_public_key: 32
  schnorr_signature: 64
  public_key_hash: 20
  script_hash_p2sh: 20
  script_hash_p2wsh: 32
---
<style>
  .io-row { margin: 0.4em 0; }
  .io-row input[type="number"] { width: 5em; }
</style>

<form action="" id="vbytescalc" onsubmit="return false;">
  <fieldset>
    <legend>Inputs</legend>
    <div id="input-rows"></div>
    <button type="button" onclick="addRow('input-rows')">Add another input type</button>
  </fieldset>

  <fieldset>
    <legend>Outputs</legend>
    <div id="output-rows"></div>
    <button type="button" onclick="addRow('output-rows')">Add another output type</button>
  </fieldset>

  <hr>
  <div id="result"></div>
</form>

## Legend: data field sizes

The total virtual size is the transaction weight divided by four, rounded
up to the next integer. The breakdown shows each part’s weight divided by
four without rounding.

All sizes in parenthesis in the *overhead*, *input*, and *output*
sections are [vbytes][].  Sizes in the *common elements* section are bytes.

### Overhead

- **nVersion** ({{page.size.nversion}}) The
  transaction version number

- **Input count** ([compactSize][]) The number of inputs included in the
  transaction.  {{page.size.nin}} byte for up to 252
  inputs

- **Output count** ([compactSize][]) The number of outputs included in
  the transaction.  {{page.size.nout}} byte for up to
  252 outputs

- **nLockTime** ({{page.size.nlocktime}}) The earliest [epoch time][] or block
  height when the transaction may be included in a block

- Only in transactions spending one or more segwit UTXOs:

    - **Segwit marker & segwit flag** ({{page.size.marker_and_flag}}) A
      byte sequence used to clearly differentiate segwit transactions
      from legacy transactions

### Input

- **Outpoint** ({{page.size.outpoint}}) The txid and vout index number
  of the output (UTXO) being spent

- **scriptSig length** ([compactSize][]) The length of the scriptSig
  field.  {{page.size.scriptsig_length_small}} vbyte for a scriptSig up to 252
  vbytes.  Maximum of {{page.size.scriptsig_length_big}} vbytes for a maximum-length scriptSig (10,000 vbytes).

- **scriptSig** (varies) The source of witness data for legacy UTXOs.
  This data is used to prove that the transaction is authorized by
  someone controlling the appropriate private keys.  For the templates
  used by this calculator, the scriptSigs sizes are:

  - **P2PKH** ({{page.size.p2pkh_ss}})
    `OP_PUSH72 <ecdsa_signature> OP_PUSH33 <public_key>`

  - **P2SH 2-of-3** ({{page.size.p2sh23_ss}}) `OP_0 OP_PUSH72 <ecdsa_signature> OP_PUSH72 <ecdsa_signature> OP_PUSHDATA1 105 <OP_2 OP_PUSH33 <pubkey> OP_PUSH33 <pubkey> OP_PUSH33 <pubkey> OP_3 OP_CHECKMULTISIG>`


- **nSequence** ({{page.size.nsequence}}) The sequence number for the
  input.  Used by [BIP68][] and [BIP125][], with other values having no
  defined meaning

- **Witness item count** ([compactSize][]/4) The number of witness
  elements.  This field is included for each input if the transaction
  contains at least one segwit input. For a legacy input the count is
  zero, encoded as a single byte ({{page.size.empty_witness}} vbytes).

- **Witness items** (varies) The source of witness data in segwit
  transactions.  This data is used to prove that the transaction is
  authorized by someone controlling the appropriate private keys.
  Each item is prefixed by a [compactsize][] `size()` identifier.  For
  the templates used by this calculator, the witness data sizes are:

  - **P2WPKH** ({{page.size.p2wpkh_witness}})
    - (73) `size(72) signature`
    - (34) `size(33) public_key`

  - **P2WSH 2-of-3** ({{page.size.p2wsh23_witness}})
    - (1) `size(0) (empty)`
    - (73) `size(72) ecdsa_signature`
    - (73) `size(72) ecdsa_signature`
    - (106) `size(105) OP_2 OP_PUSH33 <pubkey> OP_PUSH33 <pubkey> OP_PUSH33 <pubkey> OP_3 OP_CHECKMULTISIG`

  - **P2TR** ({{page.size.p2tr_witness}})
    - (65) `size(64) schnorr_signature`

## Output

- **nValue** ({{page.size.nvalue}}) The amount of bitcoin value being paid

- **scriptPubKey length** ([compactSize][]) The length of the
  scriptPubKey field.  {{page.size.scriptpubkey_length}} vbyte for a
  script up to 252 vbytes.  Maximum of 3 vbytes for a maximum-length
  script (10,000 vbytes).

- **scriptPubKey** (varies) The specification of what conditions need to
  be fulfilled in order for this output to be spent.  For the templates
  used by this calculator, the scriptPubKeys are:

  - **P2PKH** ({{page.size.p2pkh_spk}}) `OP_DUP OP_HASH160
    OP_PUSH20 <public_key_hash> OP_EQUALVERIFY OP_CHECKSIG`

  - **P2WPKH** ({{page.size.p2wpkh_spk}}) `OP_0 OP_PUSH20 <public_key_hash>`

  - **P2SH 2-of-3** ({{page.size.p2sh23_spk}}) `OP_HASH160
    OP_PUSH20 <script_hash> OP_EQUAL`

  - **P2WSH 2-of-3** ({{page.size.p2wsh23_spk}}) `OP_0 OP_PUSH32 <script_hash>`

  - **P2TR** ({{page.size.p2tr_spk}}) `OP_1 OP_PUSH32 <schnorr_public_key>`

## Common elements

The list below indicates the size in bytes of common elements used in
the scripts above.  When used in a scriptPubKey or a scriptSig, the size
in vbytes is the same as the size in bytes.  When used as witness data
in a segwit input, the size in vbytes is the size in bytes divided by
four.

- `OP_*` (1)---all current opcodes in Bitcoin are a single byte

- `ecdsa_public_key` ({{page.size.ecdsa_pubkey}})---old wallets may use 65-byte public keys

- `ecdsa_signature` ({{page.size.ecdsa_signature}})---ECDSA signatures have variable size. About
  half of all signatures generated with a random nonce are {{page.size.ecdsa_signature}}, about half
  are one byte smaller ({{page.size.ecdsa_signature_low_r}}), and a small percentage are smaller
  than that. This calculator conservatively estimates all transaction sizes based on the upper bound
  of signature sizes. If your signing device or software uses [low-r grinding][], your transactions
  will consistently have signature sizes of {{page.size.ecdsa_signature_low_r}}.

- `schnorr_public_key` ({{page.size.schnorr_public_key}})

- `schnorr_signature` ({{page.size.schnorr_signature}})---may also be
  one-byte longer for a non-default signature hash (sighash)

- `public_key_hash` ({{page.size.public_key_hash}})

- `script_hash` ({{page.size.script_hash_p2sh}})---**P2SH only**

- `script_hash` ({{page.size.script_hash_p2wsh}})---**P2WSH only**

<script>
function calculateTotal(type, inputs, outputs) {
  var types = new Array();

  types["p2pkh"] = {
    "input": (
      {{page.size.outpoint}}
      + {{page.size.scriptsig_length_small}}
      + {{page.size.p2pkh_ss}}
      + {{page.size.nsequence}}
    ),
    "output": (
        {{page.size.nvalue}}
      + {{page.size.scriptpubkey_length}}
      + {{page.size.p2pkh_spk}}
    ),
    "segwit": false
  };

  types["p2wpkh"] = {
    "input": (
      {{page.size.outpoint}}
      + {{page.size.scriptsig_length_small}}
      + {{page.size.p2wpkh_witness}}
      + {{page.size.nsequence}}
    ),
    "output": (
        {{page.size.nvalue}}
      + {{page.size.scriptpubkey_length}}
      + {{page.size.p2wpkh_spk}}
    ),
    "segwit": true
  };

  types["p2sh2_3"] = {
    "input": (
        {{page.size.outpoint}}
      + {{page.size.scriptsig_length_big}}
      + {{page.size.p2sh23_ss}}
      + {{page.size.nsequence}}
    ),
    "output": (
        {{page.size.nvalue}}
      + {{page.size.scriptpubkey_length}}
      + {{page.size.p2sh23_spk}}
    ),
    "segwit": false
  };

  types["p2wsh2_3"] = {
    "input": (
        {{page.size.outpoint}}
      + {{page.size.scriptpubkey_length}}
      + {{page.size.p2wsh23_witness}}
      + {{page.size.nsequence}}
    ),
    "output": (
        {{page.size.nvalue}}
      + {{page.size.scriptpubkey_length}}
      + {{page.size.p2wsh23_spk}}
    ),
    "segwit": true
  };

  types["p2tr"] = {
    "input": (
        {{page.size.outpoint}}
      + {{page.size.scriptsig_length_small}}
      + {{page.size.p2tr_witness}}
      + {{page.size.nsequence}}
    ),
    "output": (
        {{page.size.nvalue}}
      + {{page.size.scriptpubkey_length}}
      + {{page.size.p2tr_spk}}
    ),
    "segwit": true
  };

  // Calculate the size of each input and output
  var input_size = types[type].input;
  var output_size = types[type].output;
  var witness_flag;

  // Calculate the transaction's overhead (the size independent of inputs and outputs)
  if (types[type].segwit == true) {
    witness_flag = {{page.size.marker_and_flag}};  // segwit marker, segwit flag
  } else  {
    witness_flag = 0;
  }
  var overhead = (
      {{page.size.nversion}} // nVersion
    + {{page.size.nin}} // number of inputs, TODO: increase for >252 inputs
    + {{page.size.nout}} // number of outputs, TODO: increase for >252 outputs
    + {{page.size.nlocktime}} // nLockTime
    + (inputs > 0 ? witness_flag : 0)
  );

  var size = overhead + input_size * inputs + output_size * outputs;

  return {
    "size": size,
    "overhead": overhead,
    "inputs": inputs,
    "input_size": input_size,
    "outputs": outputs,
    "output_size": output_size,
    "segwit": types[type].segwit
  }
}

// Human-readable names, used in the form and in the result table
var TYPE_LABELS = {
  "p2pkh": "P2PKH",
  "p2wpkh": "P2WPKH",
  "p2sh2_3": "P2SH 2-of-3 multisig",
  "p2wsh2_3": "P2WSH 2-of-3 multisig",
  "p2tr": "P2TR (taproot)"
};

// Size in vbytes (weight / 4) before rounding the transaction total.
function calculateMixed(inputs, outputs) {
  var rows = new Array();
  var segwit = false;
  var inputCount = 0;
  var outputCount = 0;

  inputs.forEach(function (item) {
    var count = parseInt(item.count, 10);
    if (count > 0) {
      inputCount += count;
      var input = calculateTotal(item.type, 1, 0);
      segwit = segwit || input.segwit;
      rows.push({part: "Input", label: TYPE_LABELS[item.type], count: count,
                 size: input.input_size, segwit: input.segwit});
    }
  });

  // BIP141 requires one witness field per input in a segwit transaction.
  // Charge each legacy input for its empty stack, regardless of row order.
  if (segwit) {
    rows.forEach(function (row) {
      if (!row.segwit) {
        row.size += {{page.size.empty_witness}};
      }
    });
  }

  outputs.forEach(function (item) {
    var count = parseInt(item.count, 10);
    if (count > 0) {
      outputCount += count;
      rows.push({part: "Output", label: TYPE_LABELS[item.type], count: count,
                 size: calculateTotal(item.type, 0, 1).output_size});
    }
  });

  // Each CompactSize field encodes the total across all rows on its side.
  var overhead = calculateTotal("p2pkh", inputCount, outputCount).overhead;
  if (segwit) {
    overhead += {{page.size.marker_and_flag}};
  }
  var size = rows.reduce(function (total, row) {
    return total + row.size * row.count;
  }, overhead);
  return {size: size, vsize: Math.ceil(size), overhead: overhead, rows: rows};
}

function readRows(containerId) {
  return Array.prototype.map.call(
    document.querySelectorAll("#" + containerId + " .io-row"),
    function (row) {
      return {
        "type": row.querySelector("select").value,
        "count": row.querySelector("input").value
      };
    }
  );
}

function addRow(containerId, type, count) {
  type = type || "p2wpkh";
  count = (count === undefined) ? 1 : count;

  var row = document.createElement("div");
  row.className = "io-row";

  var kind = (containerId === "input-rows") ? "Input" : "Output";

  var select = document.createElement("select");
  select.setAttribute("aria-label", kind + " type");
  Object.keys(TYPE_LABELS).forEach(function (key) {
    var option = document.createElement("option");
    option.value = key;
    option.textContent = TYPE_LABELS[key];
    option.selected = (key === type);
    select.appendChild(option);
  });

  var input = document.createElement("input");
  input.type = "number";
  input.min = "0";
  input.value = count;
  input.setAttribute("aria-label", kind + " count");

  var remove = document.createElement("button");
  remove.type = "button";
  remove.textContent = "×";
  remove.setAttribute("aria-label", "Remove this " + kind.toLowerCase() + " row");
  remove.addEventListener("click", function () {
    row.parentNode.removeChild(row);
    updateTotal();
  });

  row.appendChild(select);
  row.appendChild(document.createTextNode(" "));
  row.appendChild(input);
  row.appendChild(document.createTextNode(" "));
  row.appendChild(remove);
  document.getElementById(containerId).appendChild(row);

  select.addEventListener("change", updateTotal);
  input.addEventListener("input", updateTotal);
  updateTotal();
}

// Read the form rows, calculate, and show the result
function updateTotal() {
  var results = calculateMixed(readRows("input-rows"), readRows("output-rows"));

  var html = "<b>Total virtual size:</b> " + results.vsize + " vB<br><br>"
    + "<table>"
    + "<tr><th>Part</th><th>Count</th><th>Weight / 4 per item</th><th>Total weight / 4</th></tr>"
    + "<tr><td>Overhead</td><td>1</td><td>" + results.overhead + "</td><td>" + results.overhead + "</td></tr>";

  results.rows.forEach(function (row) {
    html += "<tr><td>" + row.part + ": " + row.label + "</td><td>" + row.count + "</td><td>"
      + row.size + "</td><td>" + row.size * row.count + "</td></tr>";
  });

  html += "</table>";
  document.getElementById("result").innerHTML = html;
}

// For now, call this option manually from a console in your browser
// TODO: automatically run test via Makefile
function testSizes() {
  // txid: 4f10b3fc7b03a5362e40999097d5b43b9d99cb34c02fb3fe6fc2f8eff5d5224a
  console.assert(226 == calculateTotal("p2pkh", 1, 2).size, "1-in, 2-out P2PKH unexpected size");

  // txid: b169e4616d00bb27242093ec1749d5e8f69236bf704eadce3126e3b5f42107f9
  console.assert(562/4 == calculateTotal("p2wpkh", 1, 2).size, "1-in, 2-out P2WPKH unexpected size");
  // txid: b6eba343d238b7581ad9f8a8c3826eb13f0e94cd5a701fe03baded82920ac6d8
  console.assert(710/4 == calculateTotal("p2wpkh", 2, 1).size, "2-in, 1-out P2WPKH unexpected size");


  // txid: c48c1a33a6e8a05d8b69b84c6532ad2ac06f0c5d0fa931523090b97d9de86e80
  console.assert(371 == calculateTotal("p2sh2_3", 1, 2).size, "1-in, 2-out P2SH 2-of-3 unexpected size");

  // txid: 13eba154725924a83f95a00abb716fd9587ca6e099f289e3578596c78c831338
  console.assert(804/4 == calculateTotal("p2wsh2_3", 1, 2).size, "1-in, 2-out P2WSH 2-of-3 unexpected size");

  // 261 stripped bytes, marker and flag, one empty stack and a 108-byte witness.
  var outputs = [{type: "p2wpkh", count: 2}];
  var mixed = calculateMixed([{type: "p2pkh", count: 1}, {type: "p2wpkh", count: 1}], outputs);
  console.assert(mixed.size == 1155/4, "mixed P2PKH and P2WPKH unexpected size");
  console.assert(mixed.vsize == 289, "round the total virtual size up once");
  console.assert(mixed.rows[0].size == 148.25, "missing empty witness in P2PKH row");
  var twoLegacy = calculateMixed(
    [{type: "p2wpkh", count: 1}, {type: "p2pkh", count: 2}], outputs
  );
  console.assert(twoLegacy.size == 437, "one empty witness per legacy input");
  console.assert(twoLegacy.vsize == 437, "do not round individual inputs");
  var multisig = calculateMixed(
    [{type: "p2sh2_3", count: 1}, {type: "p2tr", count: 1}], [{type: "p2pkh", count: 1}]
  );
  console.assert(multisig.size == 399.25, "mixed P2SH and P2TR unexpected size");
  console.assert(multisig.vsize == 400, "round up even a quarter vbyte");
  console.assert(220 == calculateMixed(
    [{type: "p2pkh", count: 1}, {type: "p2wpkh", count: 0}], outputs
  ).size, "zero-count inputs and segwit outputs must not enable witness serialization");
  console.assert(562/4 == calculateMixed(
    [{type: "p2wpkh", count: 1}], outputs
  ).size, "segwit-only inputs must not pay for an empty witness");

  // Compare with the single-type calculator so both use the same count encoding.
  var split = [{type: "p2pkh", count: 252}, {type: "p2wpkh", count: 1}];
  var single = [{type: "p2pkh", count: 1}];
  console.assert(calculateMixed(split, single).overhead == calculateTotal("p2wpkh", 253, 1).overhead,
                 "count inputs across rows");
  console.assert(calculateMixed(single, split).overhead == calculateTotal("p2pkh", 1, 253).overhead,
                 "count outputs across rows without enabling witness serialization");
  console.assert(calculateMixed(split, split).overhead == calculateTotal("p2wpkh", 253, 253).overhead,
                 "count inputs and outputs independently");

  console.log("All tests run");
  return true;
}

// Start with the same defaults as before: two P2PKH inputs and outputs
addRow("input-rows", "p2pkh", 2);
addRow("output-rows", "p2pkh", 2);
updateTotal();
</script>

{% include references.md %}
[compactSize]: https://btcinformation.org/en/developer-reference#compactsize-unsigned-integers
[epoch time]: https://en.wikipedia.org/wiki/Unix_time
[vbytes]: https://en.bitcoin.it/wiki/Vsize
[low-r grinding]: /en/topics/low-r-grinding/
