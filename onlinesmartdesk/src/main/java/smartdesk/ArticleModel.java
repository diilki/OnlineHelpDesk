package smartdesk;

public class ArticleModel {
	private int aid;
	private String title;
	private String date;
	private String content;
	
	public ArticleModel(int aid, String title, String date, String content) {
		super();
		this.aid = aid;
		this.title = title;
		this.date = date;
		this.content = content;
	}

	public int getAid() {
		return aid;
	}

	public void setAid(int aid) {
		this.aid = aid;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}
	
	
	

}
