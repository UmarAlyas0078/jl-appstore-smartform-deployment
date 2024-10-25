using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models.Responses;
using JobLogic.AppStore.SmartFormDeploymentAPI.Services;
using JobLogic.AppStore.SmartFormDeploymentAPI.Shared.Extensions;
using Microsoft.AspNetCore.Mvc;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace JobLogic.AppStore.SmartFormDeploymentAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class FormController : ControllerBase
    {
        private readonly IFormService _formService;

        public FormController(IFormService formService)
        {
            _formService = formService;
        }

        [HttpGet("GetCompanyForms")]
        public async Task<ActionResult<List<CompanyFormResponse>>> GetFormsFromBAUAsync(string? searchFilter, [FromQuery] List<int> industryId, int? pageIndex, int? pageSize)
        {
            var data = await _formService.GetFormsFromBAUAsync(searchFilter, industryId, pageIndex, pageSize);
            return Ok(new SearchResponse<List<CompanyFormResponse>>()
            {
                Data = data.Paginate(pageIndex, pageSize),
                Total = data.Count,
                CurrentPage = pageIndex.GetValueOrDefault(),
                PageSize = pageSize.GetValueOrDefault(),
            });
        }

        [HttpGet("Industries")]
        public async Task<ActionResult<List<IdNameResponse>>> GetIndustries(string? searchFilter, int? pageIndex, int? pageSize)
        {
            var data = await _formService.GetIndustriesAsync(searchFilter, pageIndex, pageSize);
            return Ok(new SearchResponse<List<IdNameResponse>>()
            {
                Data = data.Paginate(pageIndex, pageSize),
                Total = data.Count,
                CurrentPage = pageIndex.GetValueOrDefault(),
                PageSize = pageSize.GetValueOrDefault(),
            });
        }

        [HttpDelete("{ruleId}/{id}")]
        public async Task<ActionResult> DeleteFormAsync(int ruleId, int id)
        {
            await _formService.DeleteFormAsync(ruleId, id);

            return Ok();
        }

        [HttpPut]
        public async Task<ActionResult> UpdateFormAsync([FromBody] FormRequest input)
        {
            await _formService.UpdateFormAsync(input);

            return Ok();
        }

        [HttpPost()]
        public async Task<ActionResult> AddFormAsync([FromBody] FormRequest input)
        {
            await _formService.AddFormAsync(input);

            return Ok();
        }
    }
}
