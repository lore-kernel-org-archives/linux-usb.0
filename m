Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842827;
	b=B8V/t7E3g+LahQIFQ4sloYm5Jkuljzu2zHwKYcAZ9MN9gYi2MzJ+TsmdLLrifhu9M9ZR
	 z+BQRgcU7MAP4rJcd5CzIRIWO56hLiM9/5p8JsqWv1cIdLFPLXjES9wTp/6nmmVBgBjSU
	 KDL/XUT77c82yed6Z78CjbxVX7Jevlv3LMRtBnQLed5PEjyXY8Mp0/hzZp2nDXuXmZin1
	 ZLvfE7QqZbIZJ6U4XYhFsFzyxS+IXugPZs14M0F+ZpbIRD2Q1W7tZQZoz2HTsQW2KEZy0
	 du6eAWv6AqFhfAs7eIvfZeVLzpIF6gZXxCet2/gyraisbOf8EvyUjBATjCMAn/9QXVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842827;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aIwSpBesl3XWgZ6PmqEWAclg44k3zFCdF8dcW0jSLtM=;
	b=YapypyqXyYG+1cKb6lYsRpnod3mgO3paD7CYc7oiVb3JOfQvLiMq5G/EonvdhPxNR40L
	 RdJ95Y4ojl4dbQMFKHWWRFvB1tuJ5XKbTmtqmaz9htXIsJ8KkMpJg+cJgfNgv8xHGmECX
	 uCHh/lNMWC3qKoWnzoFgqaLEFOI53Oa1BGhGr2Rhq614Lc/ozoygIyF6kflBtNU/RagHc
	 6QXzUyl71YDW+RcVhT38LDSR+joz2Qo0u+Dh1GkUeqiZggyJLQTD93gH147Gd0GSKNgp7
	 ZAULjjj4RiEeiWnF1ePzN0zABm1ym4uevQJL7NnxQ1XCgaUyj+/ERng3Ojl7HmO9nLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P6AFaQ31;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012065.outbound.protection.outlook.com [40.93.195.65])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE6A606A683
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 08:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE6A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P6AFaQ31
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dIiAcaxalKSZEE1A3fHOu8xLZqpRTc7z855E3NzGvIYFxdeE8gWODQzFx5B+khwFeP0oKaLx5cjKOTNbc2zYZMdg9wZTp1GaWO38c3VmoB/q4FBLaq4bo/0f4OuEivpaG5azdNv6BQdIZq7nws4nIgJzE1+3IDI7Oc1MvGOvJmE98Eu8hEA1wv7Q94PArhFBRwm/4fWOF7deGyBuC3Xm7oQrKq45eZVN8qnKtMbshe52++P3aG0yILYSDmcUUqbTeXYoGpTJdtbkCQ38/0EAMu2HyhgFnKu44roaW5yzgsxDUFahkLOCQWiW/cwyQsD7TuIgMeHfR7bY2r6f2hYquQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aIwSpBesl3XWgZ6PmqEWAclg44k3zFCdF8dcW0jSLtM=;
 b=Z1vOWbfbpyUFcpYiaiMXyGRbW7rO6QokTwhqg79FqliLUYPzVsAZeuZHOryqH3EHHbbBXrhUrvvSciE//08F7P5azMFk991iHrKbkNyjnIczDZrpZa70Hi5kQYmr81m0zgukk6sz9UnwA9cu+Os/qHBX1Bzkw7DCdklWQ7F9joEH8Toc/wftmkdoxf0Zfj00tZF8CUN+0N3yieNyUb+0+n94Ih5K5FlKYz16FcmG87CKlsKlsd7PJJVBWU/g8pGJiwh54vSw/e5ekHdHWeSVKQF8d5uqk0kDU5sUOgUXYteF8JAogM0h/u8U6NGwFavh8q7S9j61HflXj8y75qZHQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aIwSpBesl3XWgZ6PmqEWAclg44k3zFCdF8dcW0jSLtM=;
 b=P6AFaQ31h+0OmbnoiWgq1tNae5VmQ0fOMn1+eHnpGprmfuXhe9s6hfLolk5mTMZN8QO8O7QhFJSMoJRsgZulaS2aQp4wK53NDnuhxmuepz1g8c/lws4nxIjapA+D0Jrlzh6ZnTGgXd40Hcdx1coadDajtWfH3um1aaQ6gEbHeKE=
Received: from PH7PR10CA0003.namprd10.prod.outlook.com (2603:10b6:510:23d::24)
 by DS7PR12MB6024.namprd12.prod.outlook.com (2603:10b6:8:84::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:47:02 +0000
Received: from CY6PEPF00000049.namprd03.prod.outlook.com
 (2603:10b6:510:23d:cafe::aa) by PH7PR10CA0003.outlook.office365.com
 (2603:10b6:510:23d::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:47:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY6PEPF00000049.mail.protection.outlook.com (10.167.247.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:47:01 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 02:46:58 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH v4 6/6] thunderbolt: Resume PCIe root ports before PCIe tunnel setup on AMD hosts
Date: Mon, 21 Dec 2026 14:16:29 +0530
Message-ID: <20261221084645.3177287-6-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF00000049:EE_|DS7PR12MB6024:EE_
X-MS-Office365-Filtering-Correlation-Id: 20ec82ab-09f9-4264-73b9-08df5f3efb5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261009220027099003|261009221727099003|261009221227099003|261026140227099003|261026121527099003|261009223327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RiQrhipjqsHI+WCvgWK5zFLYrQQ+ThHgGAV4+DXq1kMawEjHMhels0DXDjOqDE76atMLGviI+4tG7szGTggywhLyFC1CfkpiEHmcSXnkZE9zkAJDA9gA3/OVzs2eOWvFgV9UAh8m/2D+IGJOkvhx/1D/wU3SgzqFtP+bO1lQ72IpOojsG0a+V7STsCHegBZCPHe4LP7F4OfFEMYPHr0IKI+MSxAWVCoUcQYlQ9S/MshTfj2HXBvCMKJVkONznbBKbtzv9ILQ+1VZ1Iu4Yawcb7y0C+FByjwnKf9vh7shfnG0JXQTRdcQBEZol9k+QpK5yazhHupYWG+CS+b17Is+p8vDjGu6X0UNdPWR7ppuAgBytKc9o65nSBXkKXX3zh5LjXSrp787HR5Q1T2BwPlVCeaN0AW2F04AgGU3PtWG8tCGbpjwS8FzsHJe5QYcZaYCrKE4QUepOG/oKixfMI1RKUJkEl86eDUt76sz3kqv+VJwFGtmEuaHJlkZPrFyH8mX0kAs1yQUpi/OG/zdZ+K3xyizMk0tI5It85ByesYDrCKjjWiCKW/rzoXiwuG5Oh4MY6OBBbthnh1DbhuTDVUhovhfks4/+p0PKSC1lYpCDRda5rbRL2+M4acTrbb+xqGp7Q6Dx2D+VOc7ddNXgouaENKwEd1OdaOt8e2QKyhyqSmj3p5uiAunyclFDGPO5tAA8B3SfaC+IBHQ8JwL7mH7iQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009220027099003)(261009221727099003)(261009221227099003)(261026140227099003)(261026121527099003)(261009223327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PkxxVBxk3zl59F5L2h+0boebI+eAfMoB8akMdywAw8Lge6y+z0GaHP8HSiqdI0zlU1vwgLbjvTIKzU9uuaVNBlbyZvvxeHwpx+aYryr6inBJGAxbs0i9sKp1lRieijGt6TmAYatQ7z2YVhiKN2GNbd5q2LoEH5xnqUdFbhTqoqsBCc6k11Gnsow13n7PDojJiQEQhXaloaji62c9pT5xYYrb1xw5q1kor0XqA82vz2fhKkOucIeRs9vEzFXBhqihhukWUOeylS/m5Qz8pntuK9IQ9HCQDtBU5yE+tTqYuBOYnn4wJW9HBmZWoIevY4+RhdpP1y4jqGUe+H4vYgKB0rMGZ/zRzo67iAxH4i4CI2WROhO30i4e/34FHjpLQZSqM2OQhodH5Pw3p3LwxGuIBllpNr6dVT2cOSq9ODx1s9UXkIwlvA4cdCNiSkDTjAy8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:47:01.8899
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 20ec82ab-09f9-4264-73b9-08df5f3efb5e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF00000049.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6024

When a device router is connected the PCIe root port the PCIe tunnel
extends may be runtime suspended. The plug event only resumes the host
interface so the root port is still in D3hot when the PCIe tunnel is
established. It is then expected to signal the hotplug event with PME to
get resumed.

On AMD hosts this is not reliable. Instead of delivering the PME
interrupt the root port may log an Unsupported Request, which triggers
Downstream Port Containment and the link gets disabled. The firmware
does resume the root port shortly after but at that point the link is
already contained, so pciehp never sees it coming up and the devices
behind the tunnel, such as NVMe behind a USB4 enclosure, are not
enumerated.

The connection manager knows when the PCIe link is about to come up so
there is no need to depend on the wake here. Fix this by runtime
resuming the PCIe ports that are tunneled through the host interface
before the PCIe tunnel is activated. These are the same ports that
tb_acpi_add_links() links to the host interface. Enabling the PCIe
downstream adapter also raises the in-band presence towards the root
port, so the hotplug event is now signaled while the port is in D0 and
pciehp takes it from there. The ports are released once the tunnel is
active, their autosuspend delay covers the time it takes for pciehp to
pick up the event.

This has only been seen with AMD hosts so do it behind a host interface
quirk that is enabled for them.

Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/acpi.c | 83 ++++++++++++++++++++++++++++++++++++++
 drivers/thunderbolt/nhi.h  |  1 +
 drivers/thunderbolt/pci.c  |  7 ++++
 drivers/thunderbolt/tb.c   | 14 +++++++
 drivers/thunderbolt/tb.h   |  5 +++
 5 files changed, 110 insertions(+)

diff --git a/drivers/thunderbolt/acpi.c b/drivers/thunderbolt/acpi.c
index c88998b7cb4d6..511974cd369a8 100644
--- a/drivers/thunderbolt/acpi.c
+++ b/drivers/thunderbolt/acpi.c
@@ -8,6 +8,7 @@
 
 #include <linux/acpi.h>
 #include <linux/pm_runtime.h>
+#include <linux/slab.h>
 
 #include "tb.h"
 
@@ -129,6 +130,88 @@ bool tb_acpi_add_links(struct tb_nhi *nhi)
 	return ret;
 }
 
+struct tb_acpi_pcie_port {
+	struct list_head list;
+	struct pci_dev *pdev;
+};
+
+struct tb_acpi_pcie_resume {
+	struct tb_nhi *nhi;
+	struct list_head *ports;
+};
+
+static acpi_status tb_acpi_resume_pcie_port(acpi_handle handle, u32 level,
+					    void *data, void **ret)
+{
+	struct tb_acpi_pcie_resume *resume = data;
+	struct acpi_device *adev = acpi_fetch_acpi_dev(handle);
+	struct tb_acpi_pcie_port *port;
+	struct pci_dev *pdev;
+
+	if (!adev)
+		return AE_OK;
+
+	pdev = tb_acpi_tunneled_pcie_port(adev, resume->nhi);
+	if (!pdev)
+		return AE_OK;
+
+	port = kzalloc_obj(*port);
+	if (!port) {
+		put_device(&pdev->dev);
+		return AE_OK;
+	}
+
+	pm_runtime_get_sync(&pdev->dev);
+	port->pdev = pdev;
+	list_add_tail(&port->list, resume->ports);
+
+	dev_dbg(resume->nhi->dev, "resumed %s for PCIe tunnel bring-up\n",
+		pci_name(pdev));
+	return AE_OK;
+}
+
+/**
+ * tb_acpi_resume_pcie_ports() - Runtime resume tunneled PCIe root ports
+ * @nhi: NHI the PCIe root ports reference
+ * @ports: Initialised list that receives the resumed ports
+ *
+ * Brings the host PCIe root/downstream ports that back the PCIe tunnels
+ * (the device-link consumers of @nhi set up by tb_acpi_add_links()) to
+ * D0 so they are not in D3hot during the PCIe tunnel link-up. The exact
+ * ports resumed are recorded in @ports; pass the same list to
+ * tb_acpi_release_pcie_ports() to drop the references again.
+ */
+void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi, struct list_head *ports)
+{
+	struct tb_acpi_pcie_resume resume = { .nhi = nhi, .ports = ports };
+
+	if (!has_acpi_companion(nhi->dev))
+		return;
+
+	acpi_walk_namespace(ACPI_TYPE_DEVICE, ACPI_ROOT_OBJECT, 32,
+			    tb_acpi_resume_pcie_port, NULL, &resume, NULL);
+}
+
+/**
+ * tb_acpi_release_pcie_ports() - Allow tunneled PCIe root ports to suspend
+ * @ports: List previously filled by tb_acpi_resume_pcie_ports()
+ *
+ * Undoes tb_acpi_resume_pcie_ports() for exactly the ports it resumed.
+ * The ports stay active for their autosuspend delay after this, which
+ * gives pciehp time to take over.
+ */
+void tb_acpi_release_pcie_ports(struct list_head *ports)
+{
+	struct tb_acpi_pcie_port *port, *tmp;
+
+	list_for_each_entry_safe(port, tmp, ports, list) {
+		pm_runtime_put_autosuspend(&port->pdev->dev);
+		put_device(&port->pdev->dev);
+		list_del(&port->list);
+		kfree(port);
+	}
+}
+
 /**
  * tb_acpi_is_native() - Did the platform grant native TBT/USB4 control
  *
diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
index 88af9ab9fde7a..70d3ed12962fd 100644
--- a/drivers/thunderbolt/nhi.h
+++ b/drivers/thunderbolt/nhi.h
@@ -123,6 +123,7 @@ struct tb_nhi_ops {
 /* Host interface quirks */
 #define QUIRK_AUTO_CLEAR_INT	BIT(0)
 #define QUIRK_E2E		BIT(1)
+#define QUIRK_RESUME_PCIE_PORTS	BIT(2)
 
 /*
  * Minimal number of vectors when we use MSI-X. Two for control channel
diff --git a/drivers/thunderbolt/pci.c b/drivers/thunderbolt/pci.c
index 9fe2ef43d8ac8..70ac093b2959f 100644
--- a/drivers/thunderbolt/pci.c
+++ b/drivers/thunderbolt/pci.c
@@ -63,6 +63,13 @@ static void nhi_pci_check_quirks(struct tb_nhi_pci *nhi_pci)
 			nhi->quirks |= QUIRK_E2E;
 			break;
 		}
+	} else if (pdev->vendor == PCI_VENDOR_ID_AMD) {
+		/*
+		 * PCIe root ports of AMD hosts may fail to signal hotplug
+		 * if they are runtime suspended when the PCIe tunnel is
+		 * established so resume them before that.
+		 */
+		nhi->quirks |= QUIRK_RESUME_PCIE_PORTS;
 	}
 }
 
diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 8c949a12dd876..0a10a34067d6c 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -2360,6 +2360,7 @@ static int tb_tunnel_pci(struct tb *tb, struct tb_switch *sw)
 	struct tb_port *up, *down, *port;
 	struct tb_cm *tcm = tb_priv(tb);
 	struct tb_tunnel *tunnel;
+	LIST_HEAD(pcie_ports);
 
 	up = tb_switch_find_port(sw, TB_TYPE_PCIE_UP);
 	if (!up)
@@ -2378,14 +2379,27 @@ static int tb_tunnel_pci(struct tb *tb, struct tb_switch *sw)
 	if (!tunnel)
 		return -ENOMEM;
 
+	/*
+	 * On some hosts the PCIe root port cannot signal the hotplug
+	 * event if it is runtime suspended when the tunnel comes up, so
+	 * the devices behind the tunnel are never enumerated. Resume the
+	 * tunneled PCIe ports over the activation there. Once released
+	 * they stay active for their autosuspend delay which gives
+	 * pciehp time to take over.
+	 */
+	if (tb->nhi->quirks & QUIRK_RESUME_PCIE_PORTS)
+		tb_acpi_resume_pcie_ports(tb->nhi, &pcie_ports);
+
 	if (tb_tunnel_activate(tunnel)) {
 		tb_port_info(up,
 			     "PCIe tunnel activation failed, aborting\n");
 		tb_tunnel_put(tunnel);
+		tb_acpi_release_pcie_ports(&pcie_ports);
 		return -EIO;
 	}
 
 	tb_pci_post_activate(tunnel);
+	tb_acpi_release_pcie_ports(&pcie_ports);
 
 	list_add_tail(&tunnel->list, &tcm->tunnel_list);
 	return 0;
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 3f230f3a71c2a..138284a1beacb 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -1642,6 +1642,8 @@ void tb_check_quirks(struct tb_switch *sw);
 
 #ifdef CONFIG_ACPI
 bool tb_acpi_add_links(struct tb_nhi *nhi);
+void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi, struct list_head *ports);
+void tb_acpi_release_pcie_ports(struct list_head *ports);
 
 bool tb_acpi_is_native(void);
 bool tb_acpi_may_tunnel_usb3(void);
@@ -1655,6 +1657,9 @@ int tb_acpi_power_on_retimers(struct tb_port *port);
 int tb_acpi_power_off_retimers(struct tb_port *port);
 #else
 static inline bool tb_acpi_add_links(struct tb_nhi *nhi) { return false; }
+static inline void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi,
+					     struct list_head *ports) { }
+static inline void tb_acpi_release_pcie_ports(struct list_head *ports) { }
 
 static inline bool tb_acpi_is_native(void) { return true; }
 static inline bool tb_acpi_may_tunnel_usb3(void) { return true; }
-- 
2.34.1

