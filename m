Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332712;
	b=2s4iaiaErlmpCm++1vO5Xu1VavOgHGDMQtTBQxjltg0gqCf71/aXBCipe2KxcCtFMoTK
	 MlPXz8TIAG38LPqlkbNaOYuhUi/NY7bZlnigx4Eql83ZxEpES58ABvZSudYzdWeoHAEwr
	 GJ3y4RXNEbuEpQYC+3sNgM95HIkyqRfrTc2xpTWEYjEWhOveNfrxRUqFlURZGtHfpGOli
	 RTENV/Pjy4s/hXUcepSMmSN5ls+Eg1cXq2FxM9bPWqNdugVn8N/um21dk4mlRHcYw7+xD
	 hIwop1lHHMG3d00u9XRoiDvNwdUnxVk+VUQ3Q+4eLalrsWK6Uv0hrCWCIHVPVKYk2yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332712;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=re/hIKjUfiEKrd17lqj2+2hGmtAPFa3MSKDcQJfpE3Y=;
	b=cHDvF716/sQ8OJb7APW81Zu+YSdp3CrR0Qwh+Pj3jl9oulV93/kOlyH0Kb0ZlLckeipG
	 umzM4/nDvq7Gk0nyx3xImA/xiYezTCBXCgXNv/63VGsTigcDFWiETSJ1oGHTMXCDYY/8B
	 1zV6QnlGsjTjxrTGk+QQqYs+0JluaQktcHMKDgG2vED/ol3PY/nTdN5ojz2QjAo4loWNt
	 YXmLIDTCoD2zgqH4nRJhK7tj5y65vKFn+UY4d1vTt/f7CiqdnxgSbxcRUvgY3rpltgTqp
	 rZAB2DqNKWwB7gcz/9ZAkoHipgr8NTjKo1EkgS62cxkhk8WvyNvjcHwXplb2gMeH9Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MatXeM2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.17
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013017.outbound.protection.outlook.com [40.107.162.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A9C606A683;
	Tue, 15 Dec 2026 11:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A9C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MatXeM2Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LXabQ7Rdk/ZuL4nUMpgnSDqmmewsNVjl7uUhrgfREzA0/ENQIwEmiiUlit+AC709SU4bBzNIj+rHmkKgcJtIRu1qqSC3jiYP4gnHqfkA+of6Kix6oOivuE7kPk9Q+hSiJ12E3n6Oi0gaZB0cZOpHctQjiTWgAU7xFUrIUGyOqUYk7OchhiI2WnK8XyrIljdtHojq6qhwFsLifblW+taDkregAdqStAU0CxQCHLBIOhncSf2r6NPrZ7Tau1kIRrNPvBIIVr69YIIBxRT0NoMvrX6ZE+s3iN1JXo3y83te3GoQTnAUBFO52mlYJcnNNhg/CtQBdYXiEyeCVrwZRJNpdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=re/hIKjUfiEKrd17lqj2+2hGmtAPFa3MSKDcQJfpE3Y=;
 b=f8OUFPFVqV7vWwTYJ8h/2tk15aClDjiNz8RFvZydV3BqakwEnxEMjK+WACxRBVkkqC4reQhuzDiZLjft3LYj92BM+VGF2onsv9c0cUgGWHGdqyoqL0nL03isuum6yCxK5G6bmOrrjsp11tpurFo7AWMh5+1vBtTX4y1McAocfhNZ37Ycdn7xGvxeyiQeTGu5CSrVp+YhdPhTwirQdkyHwx+5VGakeMgrUf9AXp4LJlYZLn4SJ8lWpCMc2wqPqu4VPQmAZlUREXKWjF0A01zI6/rJfs51sJ4RzMlePcQ/fdUT+wrsgc7VZfyAI7qZrN23iDoXXBgooAreMvHTn8bgEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=re/hIKjUfiEKrd17lqj2+2hGmtAPFa3MSKDcQJfpE3Y=;
 b=MatXeM2Y/+o0f23qjfrooy2RT0/TfdRhHwapRk9kPTCk/29ZjFEWeOqjxicP+ArUNl3JuJsfiBfrcKgOLogGSXlJOO2/kMKCvoxm4ZEGcBMOktqHwlTwbIa3pNzg8Gv7DlaVmN6733tQtOwTdpPiosP+UOIXHnLtdyrnt76k1NEEh2HJ7p1z059byhDQIJSoNGUzGp6rQQjiBL6w1cCyQW1tcXjrkrSlgdStw9Cc3bLvVIZD6XSc82Q+FlGlcpT8YJD/7HkDOZYMgqbMFlRDU0+PJRLCruPrymluqSXyAADg94xw57LokvbPS1VjwpX5DGMsZPdDh3isc62+ypI2Pg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by PAWPR04MB11673.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 11:05:08 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:05:08 +0000
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jun.li@nxp.com
Subject: [PATCH v2 1/2] usb: dwc3: wait for the port to leave RxDetect before xHCI reset
Date: Tue, 15 Dec 2026 19:10:08 +0800
Message-Id: <20261215111009.3748103-2-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:297::10) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|PAWPR04MB11673:EE_
X-MS-PublicTrafficType: Email
client-request-id: 30b1361f-e054-4776-932c-12ee2d650809
request-id: 189613f8-2a0b-4399-f67f-08df5a9b480b
X-MS-Office365-Filtering-Correlation-Id: 189613f8-2a0b-4399-f67f-08df5a9b480b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|18002099003|22082099003|261022105027099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	doTHTtiN19x34rU2lj2QEX/XbPg1x6IA/oyFIXHOUn8Jt+7vSwm6wpFX3dhdyKRhXkByxw790kI3gz/vRQuHHV6Zvzu4u4AXy5kzuBytSdR4bQyNJKkL4sg2wdYqUvKsBLuUpGNdeLKzkKAuHCBXLQADafA8u643HvfXsT+GQQrpHVkbPr7a9NYfZhcG6YbLnde7duzEp4IWMWATsIL4LC6OL9WvhhJ2RrQpgnhm8zkxwcxCAhUqhe2swpxsKqU75RZ+AMIcTnek27Q+QrteuDyNOvxaIzUQusgF2HEH5pIpNTlZGEhlznkcZDDTzPTlQYNZF4txc9hbf8YJ82DTL3SVAsm4Bp46+FdZg2TdO3KhdIcSKj4Tpeo8p7PP1O0BLmfiArq3Z9VSy3SQ1S9gakZSZqhoXt+iZs2SerOswC7uU7fFcv6PUrZLkUhbdRIRo26mQ9ssViVm3dIlEAfy0vcNYY0zQ3jbPztqZ0wqUcWPhmtvItpZf0uJhFJlHwe3DfHeA6JYKS8H80CrQhj+C5lZ8n/yQih92dImIPzsIR39nV+RM+hJxZd5/iGhYLh2xdrV9yijumvUD+dREXVH7+lLcENJvI8Vlst+9hrzezsnHMFcIkljHwH6kY7n2HkzxaUfckbFySeH+O3zjTPyOKkc6IbRVoKi9XJeNNhYNK0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cHytSIcvbQfXJOW16pb5UUr6FKFCpyYKTmLAEaLsKYDH9nzn427W94lJj3OS?=
 =?us-ascii?Q?cdgJNIFHL8x1z66igLZ7jj4ScTCWRmBg22dimXIO/6+tIEQPOXHxX6fQgP5i?=
 =?us-ascii?Q?Own/MshyF7rf25s+sMdn7ruq+ghmkl50BQKLnQ/BIqJKuwGfHLJCS1PU1/Kw?=
 =?us-ascii?Q?SSdy3THywSSJ9hpJ1wdDDR+b0V0RbujZsKtjLb69qp6GQvXAUtp6b4SoMx0f?=
 =?us-ascii?Q?lN/GxnXIudkPFSxL3m/EqTl7VqzPq7ufnYwA6lv5JtdLLHsT0Nqp95k7uNEA?=
 =?us-ascii?Q?rYF/xPW3gwHrzFc5OwKxXUTiz7UYbPQlgAKmgFWbeofT6M3t9yeFnJ2AXHpl?=
 =?us-ascii?Q?scF3yldX0wYONgtF+bFBE6Zr1LMUVcAq2t6TupPS2BAEgE+yMsdDapC1+h9D?=
 =?us-ascii?Q?4Ij/WxwudbHXsWSaAPgvuV9mRE6PTcNQ0YLE1FhenPHzyje2zF1AtShjI4WB?=
 =?us-ascii?Q?YHgPMgVfvoRlqHue6efap9iTA2aNJPkep8oUgVUlHV9OQYpah5icIyjfBToI?=
 =?us-ascii?Q?szvEmk5GvS8MpYkKRFDSimKdPROolsaUemGVl6RETYtj4rFO7HgLy0k3iLRc?=
 =?us-ascii?Q?4gI65oeSZmrJxOdmJViqT9Ic1A7Umpo7w4972W0+cdZb9zwmphIk6lJSPKFP?=
 =?us-ascii?Q?aRc4q1ErFOnn5Px4Uw41UEQ7FHYilY7X85yeYPJL2sVJdjpR5nsRnZIyP6X7?=
 =?us-ascii?Q?LunUCmFq5TsLqWL/zKN6nvYDo/OiM4wLWlg0PmLqvqJ5cVSpe/qTtVvdNrqS?=
 =?us-ascii?Q?egJpGSAr0WOnaTPXqFoSxIiGdyPEZz0NrodJSAsTuqEyi35YeYxY9dV43InY?=
 =?us-ascii?Q?KyrYCm9nzrpke88BVn6zS0v4IiWulT12PJvvdsw7YztKplx418aH0rL7/gRD?=
 =?us-ascii?Q?1Eo8QhOUydK1P5uZhTrIwEN7vj83uW8mQ4HL/DDpENNAIj+5sxBkWOP0vq2M?=
 =?us-ascii?Q?L/GY6t5i+7OeuCvXnGh9aPbd+g38DRJLbVWDfnSjJtIr0ET424bzJP8/0pFv?=
 =?us-ascii?Q?0oYJKQVA2yYoMYi/Zt8rgnA1VjSjbq298T2jUI4OvgOYRkdG4XAPEf8POLo2?=
 =?us-ascii?Q?9yhmDMRKvpRK76RcImbIuyaaIOOaVHJ1FPhAymuF913uu8ceQcnYm1aEpTs5?=
 =?us-ascii?Q?0012+MC7CwfvJAXWP5QVWO+PMTxsX3wM0v+3G1k7t2LW0fO/N5fZN74h7LBu?=
 =?us-ascii?Q?HCQ/li7zp3R6o/YZgSHBqnXybcd7uWnPhbTc6R607dYkNuR/XMjdjlABTtTs?=
 =?us-ascii?Q?HayBP/XFkMdRVMmEmdrJYY6vx8HaywIoFZw5UjnZfb2q++gzBIsgb1bK9Mwn?=
 =?us-ascii?Q?Fgr88mggbyNfLb09O4Kxx3TVJa6UNkJ3MQZ2A5XSt29yrYKFF0PdxD7du9kK?=
 =?us-ascii?Q?YRkTPNZ4F1kEJbui8zrdPXGVUDE19FU99tP8CK+C0wa385TphyXhectBAd4T?=
 =?us-ascii?Q?srzIR5teVv+5f3HJHm+C8ar5XEGQmbhg85xpH1mRKRcuulZDKE587pHEEyu8?=
 =?us-ascii?Q?VioM9rRuFn0NK5M0G0hsfFvTvrK7Khx2trpZbkRmJIe0JmL5XQKEgiXoMrHM?=
 =?us-ascii?Q?b8Pk46CFwuHrdgfBQ2ec2kxI8BTa4IHFwoTPGmrhAOviNfBJFuK+RUtsJtZa?=
 =?us-ascii?Q?M5y9asIA0utZqIiOeubWgFQiYeMxXJnqMx1dVGz29fHgZjRMLQ10fialSnFU?=
 =?us-ascii?Q?Mk6nq6FqEgYhB2r3tETwPG18h/a3jH9pb4iJ0OS7zap/IPTjvEfWYcmjBOPn?=
 =?us-ascii?Q?zL5RhZ1mGNqbp6usLkbhm94sDXHQLZ3iN6s2oiR9s8QHkR7KXALH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 189613f8-2a0b-4399-f67f-08df5a9b480b
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:05:08.6437
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X/7ivOysdPmRxFwtTwQq0Mh8U+jxQGEs5a2plfOzvPRqmpWPDs9kZEGbLSnGhHL6xusXzi7xnvK0+XjkY+DSuvo2KvQfrWlJZJ/lTlcmomjB4H6sUu5/EQv6fTsrQdf/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB11673

From: Xu Yang <xu.yang_2@nxp.com>

When the host controller loses power during system suspend, the port
state is not retained. After power is restored, the port starts in the
Disconnected (RxDetect) state instead of its previous Enabled (U3)
state.

After the controller is switched back to host mode, testing on an i.MX8/9
SoC shows that it takes about 2 ms for the port to leave RxDetect and
enter Polling. If xHCI is reset while the port is still in RxDetect, the
port does not issue a Warm Reset.

This prevents the link from recovering because the USB3 device may
still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
the device does not respond as expected. After three Polling attempts,
each taking about 360 ms (tPollingLFPSTimeout), the controller reports
the device as disconnected.

If xHCI is reset after the port has entered Polling, the port issues a
Warm Reset and the link recovers quickly after the device responds.

Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
This allows the port to leave RxDetect so that a Warm Reset can be
issued, avoiding an unnecessary device disconnect during system
resume.

Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

---
Changes in v2:
 - rebase to latest usb-testing branch
 - Add it to newly added dwc3_xhci_resume_quirk()
---
 drivers/usb/dwc3/host.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 8c38b1119198..4e9278364ee6 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -83,6 +83,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
 	hcd_to_xhci_priv(hcd)->power_lost = dwc->xhci_power_lost;
 	dwc->xhci_power_lost = 0;
 
+	if (!device_may_wakeup(dwc->dev) || dwc->needs_full_reinit) {
+		/*
+		 * The port needs some time to leave RxDetect after host mode
+		 * is restored. Delay the xHCI reset until the port can enter
+		 * Polling, allowing a Warm Reset to recover the USB3 link.
+		 * The following value is tested with i.MX8/9 Soc.
+		 */
+		usleep_range(2000, 2500);
+	}
+
 	return 0;
 }
 
-- 
2.34.1

