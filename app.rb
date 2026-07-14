# Ruby Sinatra podcast app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-podcast-123"

ITEMS = []

get "/podcasts" do
  ITEMS.join("\n")
end

post "/podcasts" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
