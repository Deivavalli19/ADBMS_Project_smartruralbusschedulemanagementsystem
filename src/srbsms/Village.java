package srbsms;

public class Village {
	private int villageId;
	private String villageName;
	private int districtId;

	public Village() {
	}

	public Village(int villageId, String villageName, int districtId) {
		this.villageId = villageId;
		this.villageName = villageName;
		this.districtId = districtId;
	}

	public int getVillageId() {
		return villageId;
	}

	public void setVillageId(int villageId) {
		this.villageId = villageId;
	}

	public String getVillageName() {
		return villageName;
	}

	public void setVillageName(String villageName) {
		this.villageName = villageName;
	}

	public int getDistrictId() {
		return districtId;
	}

	public void setDistrictId(int districtId) {
		this.districtId = districtId;
	}
}