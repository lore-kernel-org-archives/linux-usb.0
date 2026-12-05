Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796432372;
	b=Ms5HyOInzFWUdwZcTcHYqpTTNNKD31hcwl7vZmQ+EyPvsFe+fG+gPU6gbDDyU1mODKYF
	 KvYZ3vu4nzacEndxnhUaUag0kd+jWCet2NjpSHEdISSe1RGhjNLmyR4IIA9CcHn/IdaJU
	 gvS8/OlPYM9SfHR8MIVyziNvTK40driZzM3hRjgtInBhKvdFa70wOhdalXhqN439vLDiG
	 3pe7i6JBmcg0xdBROWI8WpkctIkqMte5vaq8Hmd81yl0+rDWV9+0ZCXB8JspvkaovokMq
	 /MolMsPb7wu9AydoRQlFM0eIBAXBv1D3yqNaejSFGQTaezDiX1cMKozTlQBUlCBIBaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hxFh3o9NYjzbfglr0B4YTmt2/mfhrKBc7wG1bJRDsGE=;
	b=N4dNhdG+0/OcgkUF9r1ssBPweQDbUwo/W0VZwQxDytsSYStqGlo2BZGIyljzehtEjipl
	 srYh+L6WHEIqz5AGw7PHRZvAhfLG2gOLajKfzkMVLGcOHUw1uTCKk9VL8vbmVQeAQVQjL
	 F+vOdc5UeWEv5E3Oio5pTjdXcfo+TgoVtCSGP61aPI4vmCifo/0RRtzCBpuTj64Pg388k
	 yX32K34BbDBmuQfRo752kchu65I2NrJJwN2G+pFp4IxPQSsZdj4CC4Zy5Ciusodhukwuj
	 31flGzujqSB767FOjAqCbXBOS+vAYqiv3sZzzFUnycn+hWRZXgvs462ITOCj0lb7YKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="JW/Z0TJH";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=cQ9ek4PB;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=VCZjR4yL;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1F6606A32C
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 00:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F1F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JW/Z0TJH;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=cQ9ek4PB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=VCZjR4yL
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LdYxX3820211;
	Fri, 4 Dec 2026 16:59:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=hxFh3o9NYjzbfglr0B4YTmt2/mfhrKBc7wG1bJRDsGE=; b=
	JW/Z0TJH1XKFEiwG1v2nBuCfVoqzQOXhXQPNYb4ekFpShKkNnNMmJMk44Q7mi1i8
	xXVgJ8tvChZ0mb7vCyuppBvTG6sWGa3dvtBZERM6raapxIspstNECWJC/QMkSVxw
	KN6gUixB+3TJEvsT63h7ryu/GoMltqoTM6sYyKiE43vG2Gj+khGz1rkNXp6/Xmpi
	Nr1fe7A4jRi7iPceJlrZsclibm+WPX2BSGnGUy0nmgr6DBgyJcRSeQ4rhMLCI+TL
	gVjcas4TL1JzN6yYt07S0NFWwY2XrRC+4pJCAQECHtMLufjSKIaZUhtANK7ANgAC
	cGzlWsC5Q0LrAcLQfzIz0g==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg1h3a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796432364; bh=hxFh3o9NYjzbfglr0B4YTmt2/mfhrKBc7wG1bJRDsGE=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=cQ9ek4PBosc5Q0ukNL8vh9DoJ3huLJ4QSV21yPgVsrF+VZwZx3w0jiYmX5Nnyo7+/
	 MFwQPc3Nw8VQf5CThTfG6+F9foCGL+mJuiBZU5vdyOohuJsxSYr+WJ8p3q3TF4QZ3j
	 407ZgY2x3s+OmiJaXfKQP2Gzlg9472nepAjj422yf5MJCNsUy8DcaNBd7pDvAtiFa/
	 7m9sEdnNVnklFhsPDk3akELY2zgzYmQqzVLmzhGled4DQ4bRmS1SvRpCEHc5O3Mah5
	 cmyyapRFmH5vvemAgWVvj7IfxxGl3/F/a7dJEHlVFviJdKXEKkyeV/V56ZpN0DPPt8
	 z+fRnZaIOCcRw==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 68E7440126;
	Sat,  5 Dec 2026 00:59:24 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 0E0FFA0070;
	Sat,  5 Dec 2026 00:59:24 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=VCZjR4yL;
	dkim-atps=neutral
Received: from DS2PR08CU001.outbound.protection.outlook.com (mail-ds2pr08cu00106.outbound.protection.outlook.com [40.93.13.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id B0F6140682;
	Sat,  5 Dec 2026 00:59:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A2r8zgBAnDEE9kPZY1lXie4vYwMKtkfiizzX0bHsSSYlaCPXEMZrzeYx1MUwdLo/BOwJa1ssIZEi4Q1+ZFz9nB5cQUiK4G50qbVsKghS+gxDifREzTpcxsSAGPY7ARpMVjbOm2oqmBYTk4lQUZu6LRIPZ26U+ggJTyG7AVgTTUulXJ4VRoj71ucXzFk62SffOZdl4bpvDYtrWoRUdbhPCG+MZXGjMbWBK06IcOMwwRRIbxGJB4aglve+4OVpjg5b3nhZ3bHXWPlNvg+KkBWZcfJWjszaIL0jaNEmFvEUU7HadO9iHbKLnVD0DF0Mac2jNKOS3UmNRhUJKM74ehK8jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hxFh3o9NYjzbfglr0B4YTmt2/mfhrKBc7wG1bJRDsGE=;
 b=vQ+61NJ2t0Yj9xqCvu/upCMAmpAEe26C1WJ03XRfsSIZ4j0cG/ESevbtrQFrriKR7udFVAnv58Obty9ODyc+4+PQ3XrZHb0ZS0TJLgVFa05fR6EW5kdibYxSiuWZ0eabpnmqYoPnMK/ravSs1jgfVjfQ2YuLAx1FhY/ndKK5lUFYfZ6cBQt3QjcZOYamggljScTabyQ+xgbJrJa9hosfchwemQ5vxgPUAVbb82a9dvsThraaWIVUV5tDOeJiEEFpB37ELBtkop4ww2ljuO+Ne2qCMfN90NIgw5d0OPQQw+yjTYg08iCgZuTFcpadXxu5gn8aDSNLeDpqEa5g+VFBhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hxFh3o9NYjzbfglr0B4YTmt2/mfhrKBc7wG1bJRDsGE=;
 b=VCZjR4yLn04hZsb1y971+lGlZh7Z8DYh2qsKW2vtMl704qf0pU89CwBAsarBenmeNcQI/Gg4uepwndwBoq68h2s2wiB2CoWBAERkwZ0LYccDE2Pn/RLsXR1CnM+/BXHGw+iblQdJsWyVW+TE91TV49r+lsbtJb6a5Q8jYDHag3w=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by PH7PR12MB9255.namprd12.prod.outlook.com (2603:10b6:510:30c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 00:59:17 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 00:59:17 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Konrad Dybcio <konradybcio@kernel.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiazi Liu <jiazi.liu1984@gmail.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Felipe Balbi <balbi@kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 4/4] usb: dwc3: gadget: cancel err_recovery_work after
 usb_del_gadget
Thread-Topic: [PATCH v2 4/4] usb: dwc3: gadget: cancel err_recovery_work after
 usb_del_gadget
Thread-Index: AQHdfaZZH5Dvintm50i9kmaNBJMzgrdNrEGA
Date: Sat, 5 Dec 2026 00:59:16 +0000
Message-ID: <axNhaUSvnruFU12A@vbox>
References:
 <20261126-topic-usb_dwc3_fixups-v2-0-c0cc2b75c518@oss.qualcomm.com>
 <20261126-topic-usb_dwc3_fixups-v2-4-c0cc2b75c518@oss.qualcomm.com>
In-Reply-To:
 <20261126-topic-usb_dwc3_fixups-v2-4-c0cc2b75c518@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|PH7PR12MB9255:EE_
x-ms-office365-filtering-correlation-id: 792ad0c9-6ccc-4c5a-fa98-08df526afcc3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|22082099003|18002099003|6133799003|38070700021|11063799006|4143699003|4133799003|56012099006|261009223027099003|261102123227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|10067099003;
x-microsoft-antispam-message-info:
 v4oRK5rYzV9AZH7jSYBi22fX07O2Igu3vufYqhUqDIGvn1OeRmsEdhDNnBlrzIu63A7+BSoNMD3KMHKb8tUzv/UskyAueSyL7o8x6DaO/9aI4R80Esf/8GkqT++5IJZHkt3JyVQTkodvcnFA5TY4JpwUWWmC1yPxRD/FyakNCSkzcnWYW3nNeWYMw/5J5NbRrsdPCCRWe0v3EaEX9EeEBCH+croq0W46FMfiCo+eHTi00nbcaWcrN1NuUrWHV9yNWN79/cTx67GT0kfoKnP0dP8KN0ywUY2ExdmxINmlyNptoxSSu4g1Og7t+h72lYzVi9wW9BiESkKO5hI4Gn/tk1DQcpwC0j/+XMHEYPG3a5DZM9UBGEVxnmzp6qdvI4SRMOXzTeAuXVAVCcEb3QSzNNL2WpCb+pFoJg1bXigi+2hqUfzi3igcND1LecRM+H/dt1aEG7YhhjPxFre7IUJ7nkh5j1lFFgcOXQm2mn3zBZZFuymGYLYS8jJT2nt3/Ayrf63+cm5kyp9/lQtgWARI+xMNyLLok7ZXXvAK6953e0qF2IYQuTFiPyBl3XGjtvaq/QkFBuV0HJaluRVOfwq+qTl6eq8jHTgm10TY1vPpvKQUv7fhI+5hyWs5t9g9FKzzZPRzhiv9mGpUqPNzjNFoPbEHW/MHYDGkYFjcwhwbcfq8pjuc51h6sSCBfFDI1WcG
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(6133799003)(38070700021)(11063799006)(4143699003)(4133799003)(56012099006)(261009223027099003)(261102123227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?R04rQU5SbkZSVlNCRXhXMFN3cW0wdHh1UTRvdm13ZzlTTzIwak4xV1NtZzFw?=
 =?utf-8?B?Wkw2QlNWaytvWUhlME14VnZycnRLN1cxTXZpV2RvWGppbG85cE01WjgyV3dw?=
 =?utf-8?B?MXlCNFVER1cxVUVGbXNrR2NYNVVFaVBGS0RnRk1CY3VyZWxuL2E0bnFIcXFl?=
 =?utf-8?B?UkFCdVE0cEN1anFSRWxvQWd3UytvNkk0NmF0UTZ3RE8xVWJQRysvcnJhTlFm?=
 =?utf-8?B?d0JDbkFROFhXaEF0dW1tL0ZhcVRhaDV6UmJ6cHp3OTRUZW5oR0I2bE1xdTRn?=
 =?utf-8?B?S1FzSTUvNytjOE1PWmNzOUVkZTBCc1A4RmZrQ0xueWNaV3hmbHBTdHJ6Smdn?=
 =?utf-8?B?eTdSaXd1Sld6Z3hBYm9ucitGdEVrNnhibXAxdEwzc1VSOXdzZWJjbmlGbDRQ?=
 =?utf-8?B?dGlDNWJYNnp5N3ZBZTZtSGd4Y3c3UXhQMWxKTU45akRhcUxpK0N1UVZhMk1p?=
 =?utf-8?B?clRXTVdYTWpIcGlmN1FyWVdod0xDUXo3YUtSb09ZOWRYMXN1TEszUVhXMnR2?=
 =?utf-8?B?d080Y2xiRUt4MEdUYzgvMHAzOWFXSngzSTJwWWJGQUJRaXNFZFNwb1VELzcx?=
 =?utf-8?B?d0VIN3ZKTDRDNmw3a2J6N2RhQmZaaFUxN1M5Vy9jamIvMGFzaDYyMTFrMUZU?=
 =?utf-8?B?eFdzYkJKZzYwSSttS3RZOGkwbUVNNEVNS2czcTYxczlad2wyVStOTHVpeWlZ?=
 =?utf-8?B?ZGpIbVllSU5IT2pVbUlnSXAxcnh0THAvU0VKZm9vK2hpeFdxbGpoQnFFazE2?=
 =?utf-8?B?aHpneUhCczBHaWhaRmI3RUY5bTkxN05BRmVqSFNmc3BSZ0JzbFRtbU94R1Yv?=
 =?utf-8?B?aGsyYU1jMEJBVTIzR3c1cXdQZitTZnRSMmR3TldxQU1IaFdhYXpYYlZUejdE?=
 =?utf-8?B?KzZiUER3Q1kreHQrZ2UzRUZMVXFwbjdsSGswWUw4R0ZqK01KZ20xcU93Z21z?=
 =?utf-8?B?T3JyaDRGL2lESno0ZmhnQzh0WE5WM24wajdEMHpPWEtDSnJiV29uS3NUUSta?=
 =?utf-8?B?N0xnWTJtejlIeEF3dnlWT2oxaFJWRGd1SXNiVVdYUGw4TUNpRlBML1hENHVj?=
 =?utf-8?B?YWVBMEVXZFJmTFRtdzY0ZG5oejFkc2dtU1RMa1BPWEp3cThJWU5ERXpVM0Yv?=
 =?utf-8?B?UHlXa1dYbVJCaWRBSXFFM3lzNUlqanBkTzJtTHRVWkxxa3dyVTVjZWwzWnN4?=
 =?utf-8?B?NmFxeDhNM1VTUHovSmxGL2h0N1N2UlBtVVZwQ1NYeDlHMDhkZm9OaExzOWZ0?=
 =?utf-8?B?OTNjWGxrcUxyQlNUWXJ0bGo5Z1Q2MUlYZFhjUmxtUUNYK2gwb2JRUHk0aXBs?=
 =?utf-8?B?TllGYk5Qa0hvMU1hUkdFd2VMem5BZ3p0YjA5SkFrR0crRnBmN2o0U2owUk9X?=
 =?utf-8?B?T2kwcTdJVjJaZGR2Z2RjTHJiZERHMlNDM29qOGNzYTdtTFl4dzVVQmpCSUdu?=
 =?utf-8?B?cTMwM2lRWGhuUlNST0U0STE2ZzZNbHhRQ3ppRktMdWRkQldMRllqZU01cnFr?=
 =?utf-8?B?cjluZ0dDY3cwNFkvYUc1TTFTT0NlZTJUOGRiVERnazJKSGlnbzM2VVdvUi8r?=
 =?utf-8?B?NGJjaVFGVGNzckxJTHVZWGt6ZDR6aWJvRVJ0WmJsSFI3YWl6OGg2blk4ZE1E?=
 =?utf-8?B?THRYVHBZak9mblJKMU4zQXZXbUpSUTVJbkt4QXJNWHBMbXJjdWNtQ2hDZzBl?=
 =?utf-8?B?UGQ1UUpLbkQ4UVYyZkVEVmFMQUZla1ozWUpES0JBM0ROVjZ2THZhOEJKSHlN?=
 =?utf-8?B?a29Fd1VxY3hIM3RiZThnUnNDNGVIdWFaRzlmei9jZEtZV1JlRGhWSmtmVW9j?=
 =?utf-8?B?aytsL1hoU1B6OFhGR3J4SEJ4ODRJdll5eFptUFl3N2NGMFVQbzRrQXZ5WUdy?=
 =?utf-8?B?UExPM215cm9mV2FGditEUkJoTzlhV1UxR0JKdVdjYWZUbTBtdEV0TnpxUWhN?=
 =?utf-8?B?Q3Fwc1dZdWtEYnlyUTV2RC9TalI1QzhWd3doa0VIKzNHU3plWW5PWjF2ekEv?=
 =?utf-8?B?UWZHYWdWZ1NWQzU4azZVQVpIaEFCNzNiN0dQenpVOWRiU3VWQTVYYWtPcjZZ?=
 =?utf-8?B?bmpFWDE4MTJFOE96RllQbXlCOTVpOXhXM3U2LzczdVB5SVlHWGxKVVY0bjRv?=
 =?utf-8?B?cGQrWkpwTy81dHVqSHRPUElFekw4dUF1UGMwYmx4Q3E3YVVxVXZlYUtLTVUv?=
 =?utf-8?B?MERucHVLYXVJdHN2bTB1NEcvVnllVnNRbCtuRUovZUxuRmZNLzBmRWRTTEli?=
 =?utf-8?B?RlBQYUhlWnI3NWgrL3R1OXhYd0JVV3oyNmNPSzNLZlhxYkI1Yk1SQUxrcE5L?=
 =?utf-8?B?YmRNYzBhY0FQU2JUVHN4SzhGQW0yYTU2Sjc0S0VacWtYQThYRFpyZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CF3632A5795BF74DA863BF56948486A6@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	D/p0yTpBDE+UyqU8jgnkd4KdYTLtu1eEWWc2rtvT4ZWj8Kp81qt7apuMi3ph6GJeoD5QqDUgpxZG9LAdRPkQoPLmTIYb9tReVCwhpZbD03+35Udu76Dsa4igHMQ+AJZAE/PNgOdUV1l6YyJjmVrqQsECSnfdSd2CSDKaa4A65kKY73VXLOUD+p75s1byeDjPgV+EjA5JKOoMP7jiXcFjwZFFaVm+caUYpgTV2izugj6crmEUtBNmzPnE2pPUgwnJhjYdg6uDwmkEcAt/aUViS4LV1c6iRNH9jRnvWR2MfsTM+FMplB9JEHDHmTutPXbvZ1cHHoyLuO5oYW9ZJb7Ibg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	zEYlnu7iImd06isTZ36+tsg1QoFhkrdIMGvB2Kftku7JO92pKU64FyvA92TYur6O3ZVe53igQUeiLlBHO8VCUF2BvdlxcMCJ5nlIguBwoXfSW0zxtoMuhAkrsVzjM6mhD07+N5Z5OkXPqPZOyp47EOjkjNy4yawazEK1g4Wd1G9uNbjs+4/q5xM7c5uk0hQcXXSaQyvc0zY6j1fjXesUzpfhbNjTQLK3rTTPtVzzFWYilWe7s6aNoj0mM7OWzxCA4+GPkyduy0KmxXaY1Oy29wbmLz8zGsMFZ3SY1m/etgYmWZjFdIUfmEEOVgHEjUmm3xpcail5Jww7/7VaoHJdVhcmQxGWuezfFrSY/4yeLEDwvJ7wdaijMC+0f5o9Jgl17gSf5zyRdUJ3cM9YwSmkoyYrsaEq1wRZ1qyGy5fF0oxS9Fv1ANAArz3EXQzJi9CTpDrFzyH7EkAVL6AdFPdA2h/1xM2IMN24vuScf5/8Uo97ysbKioVwdzPj10NU5+GGpkZ/yjHE0GdIL+K3qFuhn7dwTUWIs4kjRsNkI8wIa0Xu6Qww7qHgil0VYzRZq7MyNlqoQC3IorOgJ0xYJYKFshla4czPATTul0sIpMxoYnI3ohPcQceGONHO7xVwyBo5XdwpwPQG3q534jLwD5y9LQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 792ad0c9-6ccc-4c5a-fa98-08df526afcc3
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 00:59:17.0231
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xYJcDMuN06QMSi1hoMAGvjlcHEAa+tTLp7d7/GXHwwv00ydJ/qDhPgvKcR4YZORAiUdl94cMrWhs2gZnAm5A4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9255
X-Authority-Analysis: v=2.4 cv=KaRHIgYD c=1 sm=1 tr=0 ts=6b1361ed cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=gcqKoRiJVYZHbSBeUAYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMyBTYWx0ZWRfX5RUwVfEIHAoB
 ArOJcBBNgwKTO8pI1BT+HAVIta6l7SFkv+xjHOiqj3gfq698US7Y9W+hgFNjz3GcaROS2+RTCIR
 xRKl0fIqlP6iGGmpJK453CsnzyJiycI79dpZWKqC8TKruzjWv5nzXzesh3NV6xqoXFYCStKWD9g
 ECEQbBb5CNWWXHgjjpZQSrnt6Ie9uXv4IAeBRYh1UtFmtRE4qIuYKZ+pGfRViaKQqKQET2POqkU
 5SKi79k99NVU63KeGI1FWnBRGfRQX7CtEU2FDwfV9YNkf5ydFX5QOPKO1w3pd0hUOvfnLWtCNLd
 gP4HUKI2mTUA8hecAWRbXl9PHw2+OnZhKNkGv6SReeFW57laIlmUlaMJHqkt0Gsv5maCEUi4KLP
 +9VxzCKqff9D6Jn6XIP+2+4eh5ufCDCsduBXhr8ra1pBq5pC2ELsghTLlOrGfu/v//zZsNvxo2/
 l8xnUrH+Ts/ktEN/5JA==
X-Proofpoint-ORIG-GUID: IMiX1erQGfn98b5Irg9Zl7P08ZovEchq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMyBTYWx0ZWRfX1G9dDquMw5He
 ZIUhW3LLJpDJ2ssLP/TreucxQVYWfMZ0115grQl4yDWWUXnwhHOpduSVBXNPdLP3suys7CDofsM
 wcdFYuZd8nDNdtwv+IujVhFqCPhsubM=
X-Proofpoint-GUID: IMiX1erQGfn98b5Irg9Zl7P08ZovEchq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 bulkscore=0
 adultscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 phishscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612050003

T24gVGh1LCBOb3YgMjYsIDIwMjYsIEtvbnJhZCBEeWJjaW8gd3JvdGU6DQo+IEZyb206IEtvbnJh
ZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9Ab3NzLnF1YWxjb21tLmNvbT4NCj4gDQo+IGR3YzNfZ2Fk
Z2V0X2V4aXQoKSBjYW5jZWxzIGVycl9yZWNvdmVyeV93b3JrIGJlZm9yZSB1c2JfZGVsX2dhZGdl
dCgpLA0KPiBidXQgdGhlIHdvcmsgY2FuIHN0aWxsIGJlIHF1ZXVlZCB3aGlsZSB0aGUgZ2FkZ2V0
IGlzIGJlaW5nIHVuYm91bmQ6DQo+IA0KPiAtIFRoZSBnYWRnZXQgSVJRIGlzIG9ubHkgZnJlZWQg
aW4gZHdjM19nYWRnZXRfc3RvcCgpLCB3aGljaCBydW5zIGZyb20NCj4gICB1c2JfZGVsX2dhZGdl
dCgpIHdoZW4gdGhlIGdhZGdldCBkcml2ZXIgaXMgdW5ib3VuZC4gQW4gaW50ZXJydXB0DQo+ICAg
YmVmb3JlIHRoYXQgcG9pbnQgY2FuIHF1ZXVlIHRoZSB3b3JrIGZyb20gZHdjM19jaGVja19ldmVu
dF9idWYoKS4NCj4gLSBUaGUgdW5iaW5kIHBhdGggY2FsbHMgcHVsbHVwKDApLCB3aGljaCBzdG9w
cyB0aGUgZW5kcG9pbnRzLiBBbg0KPiAgIEVuZCBUcmFuc2ZlciB0aW1lb3V0IHRoZXJlIGFsc28g
cXVldWVzIHRoZSB3b3JrLCBmcm9tDQo+ICAgX19kd2MzX3N0b3BfYWN0aXZlX3RyYW5zZmVyKCku
DQo+IA0KPiBFaXRoZXIgY2FuIHJlcXVldWUgdGhlIHdvcmsgYWZ0ZXIgdGhlIGNhbmNlbCwgc28g
aXQgbWF5IHJ1biBhZnRlciB0aGUNCj4gZW5kcG9pbnRzIGhhdmUgYmVlbiBmcmVlZC4NCj4gDQo+
IE1vdmUgY2FuY2VsX3dvcmtfc3luYygpIHRvIGFmdGVyIHVzYl9kZWxfZ2FkZ2V0KCkuIE9uY2Ug
aXQgcmV0dXJucywNCj4gdGhlIElSUSBpcyBmcmVlZCwgc28gbm8gaW50ZXJydXB0IGNhbiBxdWV1
ZSB0aGUgd29yayBhZ2Fpbi4gVGhlDQo+IHB1bGx1cCgwKSBwYXRoIGhhcyBhbHNvIGNvbXBsZXRl
ZCBieSB0aGVuLCBzbyB0aGUgRW5kIFRyYW5zZmVyIHRpbWVvdXQNCj4gY2Fubm90IHF1ZXVlIGl0
IGVpdGhlci4NCj4gDQo+IEZpeGVzOiAxZmY3N2NiZWZlNWEgKCJ1c2I6IGR3YzM6IGdhZGdldDog
Zml4IElSUSBzdG9ybSBvbiBpbnZhbGlkIGV2ZW50IGJ1ZmZlciBjb3VudCIpDQo+IEZpeGVzOiA2
MTU3NTUzNGZiMDUgKCJ1c2I6IGR3YzM6IGdhZGdldDogUmVjb3ZlciBmcm9tIEVuZCBUcmFuc2Zl
ciB0aW1lb3V0IikNCj4gUmVwb3J0ZWQtYnk6IHNhc2hpa28tYm90QGtlcm5lbC5vcmcNCj4gQ2xv
c2VzOiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
YWxsL3Nhc2hpa28tb3V0Ym94LTIyOTk5MkBrZXJuZWwub3JnL19fOyEhQTRGMlI5R19wZyFZMnlx
dXZUcUJhVWRBbDZVX09LYXcwODNaanJmQXE1aGJ0UlR6M0NSQVNKdXdqSy1yVEY2MnZoS09aYVg5
T1J2RlZoWnY3YTdHdUc2SFl3TWpEQXVNd083RkVnJCANCj4gU2lnbmVkLW9mZi1ieTogS29ucmFk
IER5YmNpbyA8a29ucmFkLmR5YmNpb0Bvc3MucXVhbGNvbW0uY29tPg0KPiAtLS0NCj4gIGRyaXZl
cnMvdXNiL2R3YzMvZ2FkZ2V0LmMgfCAyICstDQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKyksIDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2Mz
L2dhZGdldC5jIGIvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYw0KPiBpbmRleCA4ZjQwZThkZmEz
ZjIuLjNjMjBmMmVmNjQ1NyAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQu
Yw0KPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQo+IEBAIC01MDQ3LDkgKzUwNDcs
OSBAQCB2b2lkIGR3YzNfZ2FkZ2V0X2V4aXQoc3RydWN0IGR3YzMgKmR3YykNCj4gIAlpZiAoIWR3
Yy0+Z2FkZ2V0KQ0KPiAgCQlyZXR1cm47DQo+ICANCj4gLQljYW5jZWxfd29ya19zeW5jKCZkd2Mt
PmVycl9yZWNvdmVyeV93b3JrKTsNCj4gIAlkd2MzX2VuYWJsZV9zdXNwaHkoZHdjLCB0cnVlKTsN
Cj4gIAl1c2JfZGVsX2dhZGdldChkd2MtPmdhZGdldCk7DQo+ICsJY2FuY2VsX3dvcmtfc3luYygm
ZHdjLT5lcnJfcmVjb3Zlcnlfd29yayk7DQo+ICAJZHdjM19nYWRnZXRfZnJlZV9lbmRwb2ludHMo
ZHdjKTsNCj4gIAl1c2JfcHV0X2dhZGdldChkd2MtPmdhZGdldCk7DQo+ICAJZG1hX2ZyZWVfY29o
ZXJlbnQoZHdjLT5zeXNkZXYsIERXQzNfQk9VTkNFX1NJWkUsIGR3Yy0+Ym91bmNlLA0KPiANCj4g
LS0gDQo+IDIuNTYuMQ0KPiANCg0KQWNrZWQtYnk6IFRoaW5oIE5ndXllbiA8VGhpbmguTmd1eWVu
QHN5bm9wc3lzLmNvbT4NCg0KVGhhbmtzLA0KVGhpbmg=
