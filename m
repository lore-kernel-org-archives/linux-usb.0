Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414712;
	b=ohCuXqCe/rCMf2UYc2hB9lMglcBo9VL+V1CNODUn5SIDqI8G9BmkgHDBsRDSyz7aYJO8
	 bg3MzFsHfC364q3W7AX+NkVBgx+ZqHrB/ayGbu3vVWUkaBfMJval/Sk2i2TTu1G0Hvurd
	 BhRQPuCUv3A9HsAZ75s1jgy4iB+UKPL/o6mPkuFCIvkkp5gzmFAEd3jURM1jicciXGkr8
	 8L6+xpOpJUPtZyMb42yOhrXMpMDDhOsDm462PL46WBe1KlHGPFbl7Kf9HhFefwGdY3tQG
	 swAIP9zhwXA2jC3qQkHzwBisDZ5ExgEnugYYoT8EBsnzgSpWVpTbaHcGGR6fAGV18YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414712;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZHz0mejf6ljq/PDDUjxfWITdS7cn14as8zK1Ug3Yj+k=;
	b=kWBPrxgcM6nEHAQL2x/u8R5tYYNleU//StbNz18mLtQUrqkJXo9BZi1Y45gDU7Dr509I
	 PB3RZeWJvNBjrK4Lvxbkd+oezbk/sQP+R4LRymJZA0GwIK5QK8I91p1sfKM4eW7Y3oPTF
	 3t10m+gRKIgSbEOOAO/praescXCXb0fwRAdntt/2LTc3c5IvsrIyitEbNm1b/y7FB/qMX
	 m4X6+EZSuadJ9zUkKfI424u/KmScuHKJEbq1p1jhxnYu29VJkBtVO7OgI8eog5TB6AlPa
	 nP/ok1R8mJF2YfsuY2j5zxFj8XykxZ6YAy6df55BNMvJt3kp+D+53Ton5+rQ3jV+xKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cMcaYcxT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.20
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010020.outbound.protection.outlook.com [52.101.84.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CC3606A320;
	Wed, 16 Dec 2026 09:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CC3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cMcaYcxT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J2+06tTGkDrKCnaZKoVjxTRyF0hmI98OeSg04Jn7AcrW6QDMtfpmKydShGAMMSOTKwhwIax9IZ0PFkg25nPc2J4fq2uFPQOMcxeXRnWtOoY7w91Xa4bwLAEpNen988OVvigMp0grTq0lb63L5c0OrA1J/5/FXW/YSuBbX2S+RK9OE7QYKuyjbtKoJymjRFn9kQ1MI77sfI1Z9UoEF7dVQDy2KW9oD18Q1wyygphxHf+UthVQNFsy2H0Td6NogZAR5/veLD6pTpvSF3WPNCCZIQlDBugzpZF426MfPjkyWpZBFkL3RTc2szfmBTNpPElJVCK5jfcZiwqcCtrBTYcdTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZHz0mejf6ljq/PDDUjxfWITdS7cn14as8zK1Ug3Yj+k=;
 b=yiUQDukr//zo2e183dLmoS5BlxXYTE0f56SYdBissIUrwYVxEiuLiKHqRaQBSVOFy5Z6pCV3bxsAN1j2ltUDwMfoxUjeUwNa2X6oJ4yLwJYVTEgWaAl6K6w2R0vh1VYQBFGO/KC8ZrmgthBrIZIif1PIETIg5HfZ8OmhdpDTDT3MafOQnjC8WX3UIqRj2XW4iO+//pklonDCtSU8y2vUajyKZqIwYpZ/FPyDzvDa42hRZ/pUMOKnOX2Ec0HoTApj0dxImHPPTHj3fyBbchsW7E2nU18+9r1FB0p5uLEUTXbZ9Mp2MA0k/grZmKaj1RHMtQDThF6Zxz+xfHTZH0JQHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZHz0mejf6ljq/PDDUjxfWITdS7cn14as8zK1Ug3Yj+k=;
 b=cMcaYcxT3uLOS1wrDjMlLZO9T3MQzNGwt0eJCGP1wyN/eU2Q2cHwgoa32hu1qDasahSbTcyHons9LOgicRAtQmMl3ZmxyWDxcUp7uDB83e361132srWvFHeQUXCdzRg2yVgLTgapFXQ7NpnXwcWyChWOGjlhf1pldT+dvnTBKkOhUuY3aPOjXxomRNtdR2JW7Iga5Wq/vg/nERhPKa/Bbp0GTdJl0VPnsWGvg9CC0ll30fOuc+ge21BS+LdEeDaACZp91Qlvh+Zd2fJwLemr9+siR0ITN+e7b4rpnpHgiXPGeDqASxZdcAtQ5Fq9AD7pGQnHjRV68LrSN2ITLo8aVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by GV2PR04MB12607.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 09:51:45 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 09:51:45 +0000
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
	jun.li@nxp.com,
	advaitd@mechasystems.com
Subject: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before xHCI reset
Date: Wed, 16 Dec 2026 17:57:03 +0800
Message-Id: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0015.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::15) To PAXPR04MB9422.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|GV2PR04MB12607:EE_
X-MS-PublicTrafficType: Email
client-request-id: 70be0505-c6fb-4e70-a615-1364d157a75d
request-id: a31225e7-04de-498f-cb6c-08df5b5a31c1
X-MS-Office365-Filtering-Correlation-Id: a31225e7-04de-498f-cb6c-08df5b5a31c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|7416014|19092799006|18002099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|11063799006|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	rKy8w8dV8Yvybd0mayif245YMFuGNCQ+IzQgH4ngjc5HcX9MZ2hrSv88oHl1fnMfqro9wlJ7gy8sQ8CvqoG74BB+5DBGxyA5YKfHe+jNj+OGfadtkFdB7SwYjedbGZ+1wx/IKRHL3akwsWz9x/GOVuweQq4ezAd5+Ke4IOx7aD0D3LABg0194ZdRtEXN/AwgrVvPTRoGnyjSB5gQLcCUsszDFMQME/EZPFkNkLU2cehSZ0W63VNJxAAPTPAqu72BQJdKDMtU/+0y/5XrLxtOTBP+VkkdvGPV7TDLMI8/9WX9LwMW3yZrQTobU+BJ/Pu8svxrbzm+2jIMH9jx/DqMqG5phaCBBoo+E2J5EOTrW3vKoJjEHMNhZPfbFUyTNgvt3fSOWpZiTxXZ6y9GrojmRPBSrHeVNm3Xo59cgS8320ZjUrwTgAINd6pIzOSZIoXE83XL52W74WCqhJGyhftDLPD6h1d+OxKj1qjPU9ID1fN2YeNoXhYzgNi1+5Qt4tBx338BOQUe7D2CyLKHb27bUtKgzIdop0txGegVgKEZxMxHsJQcCmeepdf3nl9xYufnHxtsQt8NNBpEO2lkZTLlaAnqN8Hu1nRBx9qoRq5pHf5TDYGi0ctuGYbDakvit0J3WOH1aPk2h5ubCq0gnJfqpJUZiCF+RJlh//7JAyABHH4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(7416014)(19092799006)(18002099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(11063799006)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RnFwWDFOTPul+MQZplfUE4yB5F9qp3LtkzXpipp5dhXX2QCr3lWLLHZXMf6o?=
 =?us-ascii?Q?9nEsZq3AowljG6A79uMsoqxtlszw7L7lfYchKwctJdoerFyNMcXHyV/kWBhN?=
 =?us-ascii?Q?oSHjAM11O1S1EE939l7j5yrnVesSRTgRCluj8Q5VmQ3C7I7pXogfbekbOkzF?=
 =?us-ascii?Q?xzPpAm2carPO7SsxfCA3wZAAL5xY1SNhtfYa8rmT/kGninJ+veDVtQvK5iPd?=
 =?us-ascii?Q?zVrpvKfQaZpk6Bl2FAGZGedxIeGJkOM5puiyJ8y8I5DZaQUk1At+dbMIdp20?=
 =?us-ascii?Q?1mevgOdgO8CN/EZETmm+osBXl5drp7aS3N+OGSJLzJUyXmXtBn5puUw3za5i?=
 =?us-ascii?Q?+fCH1xsJcO0Ft/ei3cemuzFuYnJxFBUUUj6vJIdC4RTmgJx28rfWYcDCrHeJ?=
 =?us-ascii?Q?01wPwCir9yfmbmJ71/XqOtd3sq6AXQ9K9h8v4dVYSmBYlbCvSxFivCa8YMo2?=
 =?us-ascii?Q?Ir7x6gW9tOfh4kF2+BS0a6bmtgVyhPajybF3bPjwtOBsGz3KivLUyM7gcdtG?=
 =?us-ascii?Q?d9EJoqt579vwniVDcFE09AUM+fuggDTf1lqcjYaOgU4zRwkpFb4lryiaVe09?=
 =?us-ascii?Q?FytC1J+pYssCFA7uOJBRPNjMYyhWipOFitpr+ZOPf1Cd1SKUMZo4XliKvyIg?=
 =?us-ascii?Q?nwRSOFAmrwdvdtfwawaf+4R+N5injlpYqctuu3+KYytEGhJjN/pYq2m7mKzk?=
 =?us-ascii?Q?J65DSlYKApLMAQO/Z/4GpR5Z5j8jBv0yGYvOa60lBLB86G3fQzjl1qGRhBZo?=
 =?us-ascii?Q?BRKYJ1jKQS6sTo8W3H+9P3OdVs+oGBL9hR2JfDLm1UFVEespVaE5Qf7tcmRc?=
 =?us-ascii?Q?2ZCRbh2LxVNKwa3zdoRlcxY3ZcLxjM9F4UyUWM5qA0nj/Hfa/6Wr/6HNiy9y?=
 =?us-ascii?Q?hxTH8spE/NYmw4Lku4ifrsf1va6HLuTaunPqg2tFh/Q41chH9b4FqDq31qsC?=
 =?us-ascii?Q?0sZY0Dp569MPRkQshje0DVva9KrljG7ce2fiQvwo6ocxtgeKY7P4KM+SjxIF?=
 =?us-ascii?Q?dqQd/h8ktDKvrAijitT4i1M6aNt/Ds58+pHtiYp0dDMl5fuCxmDGpexM5wm2?=
 =?us-ascii?Q?ak4AWQtN014NBpA6L3lRyQ7r7hqreScAgb+FXUCecKoZEc1clif+4t1vep++?=
 =?us-ascii?Q?y86u1LG3mKpAYlK60q+zNIZ6SW36y6kOlE/OANg8YDk5MC6ZqNmxG0SMvy4M?=
 =?us-ascii?Q?1lwrVVwKuNEpdYiRteN55M7GY+mPx8841I9elSDb8BReZfcrJm60ytQkGNma?=
 =?us-ascii?Q?3h3UMPHGspIkuwfNxOILzeIzxVVutwm76MVeeY2++Om6XBb5FsHIFYvMcwQ4?=
 =?us-ascii?Q?ZSrDtlNcadN0QEYkk2M6Vs6qd8o/WxMVMyVkwdyOmYfG6V27wZHye3MPhCOp?=
 =?us-ascii?Q?LaImbO05juWH9cnRxTpZZlqQCa+ppJ6LuC9YCCig5a6RGxS9++lrpORxxBqZ?=
 =?us-ascii?Q?6e18t+fT1l2Oy0jgLUG2XunwY+RgX+ZbKY8FryJ71Ha8B992pIC8iiVOm/0R?=
 =?us-ascii?Q?zcF9tjLzTCRfDEW6ENjn8FUnD7PJfm/MhrH6bP66JR2/o9miiM+fmxdy6k/N?=
 =?us-ascii?Q?W4B/gKoT1Js3h8mL+3NsmZQ8VdyeuVxavHleW7ihx7N89V4yrs++gsb1jwpj?=
 =?us-ascii?Q?ynId31KGMdLlbSL/gqA0CC/be1EhVThrAB6yLyciaxc6LUsfqQIv7OvgNSlF?=
 =?us-ascii?Q?Sf9RpuHXkEj1vlezGHC2tiL5I0bqurlK9esSdHwXKz8Dzcdh7LS98pwOQz//?=
 =?us-ascii?Q?IcWWPcWgALrNjAM8QqAaaLZ3h11wx1NU4DgL+4GI8BTTip+mOPYS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a31225e7-04de-498f-cb6c-08df5b5a31c1
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:51:45.3909
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aMuDX8lw94a+bDzaXf2TSoVsP0N535bNxqD4w6CwlaEDOxer7/eoUKRxI7mjyWbFhssu+yrEHgW4bLuJEyx+TN4AE/Ez6egtpkgn2QTEjnCLB/T/Kjp4wqxBbXezY8Go
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12607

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

Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

---
Changes in v3:
 - Check dwc->xhci_power_lost as suggested by Sashiko AI, it's more
   meaningful than previous check condition.
 - Drop the addition of the needs_full_reinit flag in dwc3-imx8mp.c
 - Use fsleep() as suggested by Frank.
 - Add Advait's tag
Changes in v2:
 - Rebase to latest usb-testing branch
 - Add it to newly added dwc3_xhci_resume_quirk()
---
 drivers/usb/dwc3/host.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 8c38b1119198..71438eab3c48 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -80,6 +80,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
 {
 	struct dwc3 *dwc = dev_get_drvdata(hcd->self.controller->parent);
 
+	if (dwc->xhci_power_lost) {
+		/*
+		 * The port needs some time to leave RxDetect after host mode
+		 * is restored. Delay the xHCI reset until the port can enter
+		 * Polling, allowing a Warm Reset to recover the USB3 link.
+		 * The following value is tested with i.MX8/9 Soc.
+		 */
+		fsleep(2000);
+	}
+
 	hcd_to_xhci_priv(hcd)->power_lost = dwc->xhci_power_lost;
 	dwc->xhci_power_lost = 0;
 
-- 
2.34.1

