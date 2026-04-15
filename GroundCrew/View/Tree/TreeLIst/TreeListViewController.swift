
import UIKit

class TreeListViewController: UIViewController {
    
    @IBOutlet weak var searchBar_TreeList: UISearchBar!
    @IBOutlet weak var tableView_TreeList: UITableView!
    @IBOutlet weak var btn_UploadAll: UIButton!
    
    var arrTreeList = [TreeControllerModelResponse]()
    var arrFilteredData = [TreeControllerModelResponse]()
    var treeViewModelRequest:TreeViewModelRequest?
    var plotId = Int64()
    private var treeController: TreeController?
    private var apiResource:ApiResource<Any>?
    private var treeControllerModelResponse:TreeControllerModelResponse?
    
    required init?(coder aDecoder: NSCoder) {
       super.init(coder: aDecoder)
        treeController = TreeController()
    }
    
    //MARK: - ViewController LifeCycle Method.
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
        do{
            treeController?.delegate = self
            let treeViewModelRequest = TreeViewModelRequest()
            try treeViewModelRequest.setPlotId(plotId: plotId)
            try setTreeViewModelRequest(treeViewModelRequest: treeViewModelRequest)
            try treeController?.setTreeViewModelRequest(treeViewModelRequest: getTreeViewModelRequest())
            try treeController?.getTreebyPlotID()
        }catch let ErrorCode{
            print(ErrorCode.localizedDescription)
        }
      
        
        self.tableView_TreeList.delegate = self
        self.tableView_TreeList.dataSource = self
        
        searchBar_TreeList.delegate = self
        arrFilteredData = arrTreeList
        self.tableView_TreeList.reloadData()
    }
    
    func getTreeViewModelRequest()throws-> TreeViewModelRequest?{
        
        do{
            if self.treeViewModelRequest != nil {
                return self.treeViewModelRequest!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetRequestModelMessage()!)
        }
    }
    
    func setTreeViewModelRequest(treeViewModelRequest:TreeViewModelRequest?)throws{
        
        do{
            if treeViewModelRequest != nil {
                self.treeViewModelRequest = treeViewModelRequest
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    //MARK: - touchesBegan Method.
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    //MARK: - Upload All Button Action Method.
    @IBAction func btnUploadAllAction(_ sender: Any) {
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Add Button Action Method.
    @IBAction func btnAddAction(_ sender: Any) {
        let TreeView: TreeViewController = UIStoryboard(name: Storyboard.TreeView.rawValue, bundle: nil).controller()
        self.navigationController?.pushViewController(TreeView, animated: true)
    }
    
    func getTreeControllerModelResponse()throws-> TreeControllerModelResponse? {
        do{
            if self.treeControllerModelResponse != nil {
                return self.treeControllerModelResponse!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
       
    }
    func setTreeControllerModelResponse(treeControllerModelResponse:TreeControllerModelResponse?)throws{
        
        do{
            if treeControllerModelResponse != nil {
                self.treeControllerModelResponse = treeControllerModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}

