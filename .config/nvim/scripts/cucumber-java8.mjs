// Node --import preload for @cucumber/language-server. Its Java parser only recognises annotated
// step definitions, so this adds queries for cucumber-java8 lambdas: When("...", (args) -> {...}).
import fs from 'node:fs'
import { createRequire } from 'node:module'
import path from 'node:path'
import { pathToFileURL } from 'node:url'

const STEP_DEFINITION_QUERY = `
(method_invocation
  name: (identifier) @method-name
  arguments: (argument_list
    .
    [(string_literal) (binary_expression)] @expression
    .
    [(lambda_expression) (method_reference)]
    .
  )
  (#match? @method-name "^(Given|When|Then|And|But)$")
) @root`

const PARAMETER_TYPE_QUERY = `
(method_invocation
  name: (identifier) @method-name
  arguments: (argument_list
    .
    (string_literal) @name
    .
    (string_literal) @expression
    .
    [(lambda_expression) (method_reference)]
    .
  )
  (#eq? @method-name "ParameterType")
) @root`

// javaLanguage is internal to the package; if it moves, start the server without lambda support
try {
  const serverEntry = fs.realpathSync(process.argv[1])
  const serviceEntry = createRequire(serverEntry).resolve('@cucumber/language-service')
  const javaLanguageUrl = pathToFileURL(path.join(path.dirname(serviceEntry), 'language', 'javaLanguage.js'))
  const { javaLanguage } = await import(javaLanguageUrl.href)
  javaLanguage.defineStepDefinitionQueries.push(STEP_DEFINITION_QUERY)
  javaLanguage.defineParameterTypeQueries.push(PARAMETER_TYPE_QUERY)
} catch (err) {
  process.stderr.write(`cucumber-java8 preload skipped, lambda step definitions unavailable: ${err.message}\n`)
}
