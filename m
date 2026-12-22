Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797904879;
	b=G1U0sHsxzlkKvp8lff9913G2ZD8XpNHfi70t4S9k5nKm1VSLTnFdrpptDOBGf3Tvzk6T
	 axQIzKmoyV4a1xxfC4dWaFrqpJCbR+nHevwEOJpRESIhoDx0SRHg6LTZR+hjZ8wJQt07B
	 APjxKp9HEq71pKtQT7L2mVsrdyNCSyFGQujy5YOD4OXu+CIYzAGLbD53Pxm51gvVWOxGe
	 L+U1L4E7eWG7XClwYJ4tS9IUuec6FbPWgzGwGna+brsFkwkxA5Oe/3Mchp96dgr3eUt3R
	 NItd0/NMi7ozzBJg1bY+d6wxg1ZxlfkPgjrDjgoPnQRGIvtmtn2846TmyUqV115T8VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904879;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=;
	b=WhGUZvx6v66jAWZthFuIPBu/oTIVVUTAyf+AANUC5qjbsZsQzJMgRGVsWfhzDAlA/yJ0
	 9YKo2sih8qzUkZojVa1iR9FXCiJeKXmqAoNjUrXLkLWoVCPVtduPWXNabiIHRHAaJFSx+
	 t+cQQBpOnFbzy3JQIwY5zV1Bj2o7tp3yjkLYCIG3T9dbirMNJNgQM2z8EGceo3VO5ihYw
	 mIIwT1Oz/QjEFxvHiPzcd+6jqLdN2ej8rzMZ1anygNZ9hfFOluVHtwXhD2Xj1D4DbcjR/
	 WNN8rrZpNHom2ixmGkzSXDea7VDiF3M025aCh4w7be3wplnEr1M1dXqveN7K3OKMDhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=kpbLy0bX;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=CSZWZVwa;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sjgCcP1t;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EA9606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 02:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=kpbLy0bX;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=CSZWZVwa;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sjgCcP1t
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0nPT91330241;
	Mon, 21 Dec 2026 18:00:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=; b=
	kpbLy0bXz/3V4/RzJoAm9gUa0fWI7p+sYOAt/OFRFZRoYocT3gVAKfKn35v4exks
	qf9FePzlULMcsccyMTgaRvetfAuxPba7LuNaEXqZy2uPCGTxU9Gq+K4rss3Wxy41
	vNOENPYgx0TYw3ld5h9jCWaT8qQFnGMQNJHEYFO1r9XPn+zgdWfcNY/2bahjmV50
	AqkqhittMYYbHJEoaafqGXy+fNRfidvlGOy503Brb7IgN+hvEYkYoG4msyV4N6mF
	GGx31W1VRHMaKZN/b9k7oxktaBNrFgpwVWXHC0ECwjwGfh45EyQLrzQA+fhyEXSe
	q3vwJR9Irosxh6vSpmGVgA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jq7qytxse-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 18:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797904857; bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=CSZWZVwapIpKMzQXsNwN0QLRIH3NreE4vGRk0xI/pfWIS42siQdaAhZvj+Zo0qpnS
	 IXBMj8QdH2JE3EY3sgCKtb+C+4JkLJHlgPvfHjVm5Trys3ImPQNiOxphjW9eu2R9pa
	 iUCkv2IcrbjtdkY3ndJiucL4kX8bCfSLb68sZ6BuXQlydvImFa/0NUA6kRZqlquqoU
	 ZbzwmHhzjB7jJ4R36BmkCiIpDQsLw3L+Z/DenYXdF02wlvztyVr6zqzuW0/SvXaL/+
	 XOt29LGicRPmH0bLiKSYcRhn2TbRscULr3GR+KUiQb3yrl64mSnQIPNFgQsicuua/9
	 rH9nfflm5eLFQ==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 95592401B0;
	Tue, 22 Dec 2026 02:00:56 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 04D6BA0073;
	Tue, 22 Dec 2026 02:00:55 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sjgCcP1t;
	dkim-atps=neutral
Received: from BL2PR08CU001.outbound.protection.outlook.com (mail-bl2pr08cu00106.outbound.protection.outlook.com [40.93.4.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 9526740122;
	Tue, 22 Dec 2026 02:00:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yv4dzW5y9Wo8E5y97+xiIjtBWy/doBvLTsuLf4YeRjiQvbSdJ1hYaWl09AYJ10+VHTtrIHm0D9gmucO+WM/YuNu2QDNVTEAiC1FEpdlwveW/tW81ISKI/gI+VAVpk2VEbPXSFdSTDW5pzHn8mFR2kg8eyWIqytJNFHvWDSVr/2Y6LKWZPtND0n2sSt+2Se8MohMhJN0FEgn6dCs0Zydb8SHOJE3545WRSX4uV6wiPrdE6Dznox57A/IN3O8w//BAqHSqJV9RHoTQ7C6FODx2sOivUrJv+lXOmDQDs6z5C0zlxjJ1zQtT/mM1++PqF+DUV4SnNT+L1ImASTPe7gvJqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=;
 b=dDoyjCNZ4T12TrU1FqyJ3K6hZ/eQQar0ln3zubgIpzAJSCoxkkc1erRn7sIEbIIxKdo5KIJSNdUCM/5E7qSFHYCBSa/S+FXOP08HuYlC30qdf8AXVqlEq/bGBatH2U+y+soi0CU6a2Bw3DDn2POr+HUrZwyWg1Fnt2S1sVT/OANHXWnKNm9rvycHqZ9HhKiYOygnG2ezijvJJey/+QWa3+Pgf6udVKf0U6OhgH3J4LeMrDjCUh58le7ubccyAc3mhG1/wfP1nr2m2iEPmmUVT3EnFPY1BmuBHb4a9trszMxqNVbixBIakXIbrbHK5LTbbUaTgZ0FeFHz4I9RPP7/3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=;
 b=sjgCcP1t8BNjSDdM7Ej2ApS6EPpAH2Fpn3PF1veJrJlvj4DhQuT32YfURA/u9zT3fhGQsdVStYcMmRlhrIfWsLr7RhHcbKFQvLzADHzYU2gz6cB7/dcChff/IlTIkkJj3BtK/hoZbUnwWSSvsorwxzFQEXtcRdjltozIIA3ut8k=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS0PR12MB6654.namprd12.prod.outlook.com (2603:10b6:8:d1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 02:00:47 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 02:00:47 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Heiko Stuebner <heiko@sntech.de>, Alexey Charkov <alchark@flipper.net>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
        "kernel@collabora.com" <kernel@collabora.com>
Subject: Re: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Thread-Topic: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Thread-Index: AQHdjl+DMSFvwiskJEOSfUqXiAxJgLdoU8UA
Date: Tue, 22 Dec 2026 02:00:47 +0000
Message-ID: <aynUmXnMipAkncqC@vbox>
References:
 <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
In-Reply-To:
 <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS0PR12MB6654:EE_
x-ms-office365-filtering-correlation-id: 99414481-9a5f-47b3-d83e-08df5fcf656f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|6133799003|38070700021|18002099003|22082099003|10067099003|261009223027099003|261028144727099003|261102130727099003|261102123227099003|261022075727099003|261022113327099003|261022105027099003|261022115727099003|56012099006|261021123027099003|261021130227099003|261021133027099003|261021121427099003|261021135927099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|5023799004|11063799006;
x-microsoft-antispam-message-info:
 ZrV9JjshuWihUqRNeLa1OYj2RYOwo0ZGWksgxm1xEkh/KzDd0RwaFLJ8IC4pZhK4Z3spE3dOM8hY0D8ZqQM2e6FwElyIUy2LOfuIGuhiRogGYYEwVH9H4tppslTR6iTPPAJ5uy2/o0iLm5iBd0mR+C4Ey8B8fCTB3Nt3iYn4h60DinLcGjFAsf65VlZ2HtDquoxgbxAKFjTIubU9rtRq48go0dr2goB8nPuW4j18d5YGQBrzoSPhRSVPfBcAMZ8eSZKTO9IFk2EObFq1IcyP87wNnXgtTbWwcWSmXAdKYm6JiYI3tZWr+xdBANJNbA5jFghILc4B9KekvsQe60vxIXsLCNK8glTinTAqSIQg4HLaRHGemEz6QHETSBwtMvi3izXadDCO1KZaSRATLNG5g6KmkBR+UH94PIG02s/iNq+01DqiBr18Xuvzb6SV9+UKlk2g6PFzhFU1L6pGE6Y+HKaWcHQN6TB4s/pp3opFSUSRWew2JELJLvgBt2LdHPXPREajOpAbOrcHBkSfbXemg4OLPKhOEdAwoVluNUC87s8EEV4NNLaRCrlvKpih1021or+tHgaZL9J9dEAui9Pwjl5j1yM232gRm3ndpPaawygKW6HHvSuqq0Xql5/UbNYNiHpiDEK2LUnF4Cx7eXbrIJbzd45im6Jctf7t1+vfQMwqrEpq9K3KjlV+rzMZH6GJ
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(6133799003)(38070700021)(18002099003)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261102130727099003)(261102123227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261022115727099003)(56012099006)(261021123027099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021135927099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VTFYdkVFYTUyOE5BOGs1NFR6Nng3d2N6eDBKaFl1WEtNTFJTOTNIaHlIb1lw?=
 =?utf-8?B?VG9aUFRzMEtvNjZXdVEyR3FMKzQ0SXd2OXVSMEkrRXErQ2VBTWRWN1QwaWt5?=
 =?utf-8?B?K210a0xWRE9qaCtwNFl6cWNJa3VVWGFvODIycWJnMkExTDdrZTYycEVoZGM0?=
 =?utf-8?B?RWxaTzgyckFyZHk1dHhLSUZCTE9aTitYOUNOSktCRktoWVRLdUE1RnJLMDJW?=
 =?utf-8?B?amlmdmhMQXJNUENOVHJDWnZiNEdtUzJCZGpXZHVwbTlYQ3N0cmlhODNVTlMw?=
 =?utf-8?B?QVpjRDFLSlI5dDg0YjJnYUI3SWdQbFdRZllEUEozM3k5a04rTEx6U040ZGVn?=
 =?utf-8?B?MGk0QWppaTVXMkpaT1c4UnFIbVc1WVBrSit1TkttM0t4WUplL2RHc1BSWFp3?=
 =?utf-8?B?ajgrNXpOQzR3aG5zclc1Z0pLcVhwYXpUNmdIWDZlcFY4TzVSblFpTjlYYmRs?=
 =?utf-8?B?OHdpaTVOaTN4Umhra25uYjFVKzhhUXkyRnliN2FOeUxUVU1TU1gzcFpDT3NP?=
 =?utf-8?B?RzJtSmdxR2VGWHY3MS9Ua1M5TkcvUlJJbHoyRmhSNFRlYW1DcmMyMUhpUHF1?=
 =?utf-8?B?U00zdGNqVmJlRXNHdFRjUW9SQjFMdWFvWXdiOU9sWFdQek1UTmxvdVZrNTM4?=
 =?utf-8?B?WGJTNE12ZHZlMHB6K0M4OGswYzcwWVJrWmI3N2dpOWlBVFhLWHIvdDBaNFc5?=
 =?utf-8?B?N2NnbVZhNzVFT0JyL1hrL3JBNkN5SDI0N2V4MjQxUnJlYlh4c0pyV3hRQitY?=
 =?utf-8?B?Z1ZDS2JYbEdxbG9iRVpXRG1CZ1dheWxpUGhVc0FPSWY4cWdQK29Zc2srWWN0?=
 =?utf-8?B?Y0RleXNSbUpBTEVrb0hkcjdVN3FKQ1B3cjZXSDlURGd0T29aK3VvYmRZY2M2?=
 =?utf-8?B?SXBZeW0rWktMOUNybWNxNEdRcGdsUGhTTW9kZTNjWnQrUzVMMTV2NXkxOG1q?=
 =?utf-8?B?RlBzMDIrQmNYekJiMWs4TStBUkhlL1JSZFp0VDNHRkRJelFuS1daQzBJN3VB?=
 =?utf-8?B?VklnWXVtSkxPUDVzTEFZVjJsZVlQaVF3bk5DcGtwbXBkM1ZkOW1IcE1RbDly?=
 =?utf-8?B?SGJoUThXcDhiS3dmVHRUZ2ZsMUhVQmh2cmRiTnRvb3phOVFsakp4Q0V6Rlht?=
 =?utf-8?B?bHlLTDJYRENkbWl0dllhbjVOVkVKbmN1Z1FtZnJoVUh5MEdrS21ENzdTTmZp?=
 =?utf-8?B?TWRuSGtqZzBFYU9saVpYcWZxK2ZpV09jTERVTCs1eThpZHhDRGNjUmJtazFL?=
 =?utf-8?B?aGdSTkY4Qzh5cXIyRldlOXBjZTBWWXN3T01GVnFQNm1PbE9aWm4weGNmU2NU?=
 =?utf-8?B?aXBySWVmQnJpTGlNbGtkQkpxcUk3L1lrY3RWMW5sWldUZEdJZlZHa1B2a2dz?=
 =?utf-8?B?bldRbEdVRlgzS0pVMThFK094MDlaZGRMazBUVkJkeDhlbXFhaWZUTFZkZjRC?=
 =?utf-8?B?MWlwYkJab2tpRElHdk9OMFk4NU9QTWlMbUZrOWE4ZmFwMDNEUStONDcwcWhz?=
 =?utf-8?B?ejFuQS9xaTlQTUp6SFIwWGVuWUNLSVV5NEswZDgvaHdNNkdPVzBML08yMUVp?=
 =?utf-8?B?V2FNaWxyN0VVd2R6K2dwYkkxNGlWaFJsYlBOMTJrNDg5cCtqbUhWYlIyV2Vt?=
 =?utf-8?B?d2JpaTM0UkN6N0hBcWE0SGMxRGhZaXIxb1VZaEtKbmdtK0QzcWFmL1doN0JR?=
 =?utf-8?B?empUQjRRRDBxMitZcndiOXk3TjJvWWVzckpwOXlZZ1VLM0FCR0pLVWJhUGxP?=
 =?utf-8?B?QUg3TGdwb1IwUVYrWXVpbFZObWhkaUtLQ1VPTW5DYytrSkNEMUdSTVJXUG8w?=
 =?utf-8?B?Rm5KVzhQakFtZGpnVW5PYVFLb3d2YXhtblFxUDFIUDl0TjdzQ2VnQlV0a3Jw?=
 =?utf-8?B?Nk1jRnNOclZkN2xJVUVDWWtnc1NBV0xEUDFleXpwS0RZbmtMTkNkTXdWeHFY?=
 =?utf-8?B?RkR4bUYxYzUxdHRlZnFkQ3FnQjJxTWw2WE05Z3BjWkNYUk1PRFpydmR1K1F1?=
 =?utf-8?B?UnVwNjFUSldEb29QMlZROXRyQzl2TVd6c3NyZ3B6blhERkxwMEsxSWtpaG5s?=
 =?utf-8?B?R2hCZXZnRWtFRjR4a01CbTNmSkswS0Y3aG92NUdxcmdpcjNJU2N0aVhxQlVm?=
 =?utf-8?B?UGxhWTVSSk01TVk5ZzR0TkZBazJvSWpKZDNUZzZwTk9jdHZrcUxNbVorVFFx?=
 =?utf-8?B?eHdMcC9wbE9NbmJsUVBQM0RncGg5dTBHSzNjNlFCZHI0Y1VOb1VQdVBTRnhF?=
 =?utf-8?B?YldQNWlXbDA5QzEzWmgremorbUFwWmJNbjB6WklLWnA4M3J2Rnh0ZlplaTl1?=
 =?utf-8?B?NFF4dGIxYzdTdVFRMnBGbG45M2d6ektra281eVZmQmdwZGlwb3BLdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3D356949F4E6DB4CABF361E3A0787200@namprd12.prod.outlook.com>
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
	SQJydi8EJgR0IXN4Ozm7wyea9DamPLNmCCqB7Y8U0lNJWs0uAGIkqCATv7LsF9boR69qSidGZTPaCxudhzgGReqSA8tGLYwLiImf5mTnF6uKOiHtB6ltkS5VT0sXbItw+J0jqFomBw+JaTTotulmGpadxxLVF6o/yuZewwyCIphQyVKl5JGY5qUeeF0l7cvIXvcbGm0qrN19iGV37pKEP9AI/PlTDvFDZeh1N5ssyhr/lOEWLYIJaaT+e9oLR4dudyhiL9l6e29KADc87vc3X6X09HvZFCXEhMYzy+qV87TkXgEZX75BVy1HVJHn1CKBxBEVJQElIHSJzJo1gftyIw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	0YF53jZE9L1W9k14zPiVJ9R6uwK0Qe4na5VA28MZv9xiOn2nfuTAcdOpw51i+lBcyiTCvyTipAAbrTOp/+h1dYODq9FIILDcJpj12PXmaPdoaiKfjUlj+AU1LqGUN0rwHQm1BOemJ+m/d8DROto9iQ7MXFwh9Yy5rIEIzgKYMWeXrdhsX/MM+MYIRPciYX/8J77EibH9BgIFxE+Q8aPPWC6ZJAbcWOxj+di/3QiaYk6OJD7b36oZt4YIbeVJtd1I0nyJABDXEm2mTj8tsrcGYVBwHyjQ16SEP+X+qzugX/1BURN9DyhfnewnOc6vv75wcTB3/mX6WK9uQ98u6lNvCN+Yarn2894G50I7RadoOUL060kpNE07IfdOyGVl0xYMmqor5wutMAkCyI2sX0qg1vL2E5c94rHnxyV45g8PW0eGPnF8IXvCMTI25+cNbM+i5XXXI3Gk9TXtQLMmMESA7M0Z/JqNZEC1Lo//KovbS6Iu0ox8NR26X/MX/Xu+75hTPP7nGsqC+vyjR4xPYvwiTuPRNJBO10VZ4i0riGrivexzmx1ec+IBH8T/PhkNyEWb4edmNuk56w3+30mSxhy8dV8GQ4OkjvtlqiZwIkAbgHivzt1NHKWkkcfBo45RK9Pczf+cJJqpL3UkJvEnQIvb4A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99414481-9a5f-47b3-d83e-08df5fcf656f
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 02:00:47.3707
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rB/0Ppgm+5bJIBl2Z8eNAlT6iVDdUAqatJa8FfVSs+g3Z4MojJOn/ciEd65tIA5GMASblrHskLUmxYk/aWlq5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6654
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfXx6PJmNK8yfHP
 Zkf8V6D5lr0RHCPhZUePXOHZAZ2INMJ0KZPSQ1Ju2mT7duE8sZxznzMfP1ybROXv1aqMKRPnnHS
 dz3SIXYV5xjz2UDlwattUSrKIpL4Q4KGyrz+k3LxOviZUZLuUwsHud3qKimGztC96CBwVDFe/tX
 lbjXoMRpGlBrLvXSrAaN3NZgrkIm2eAmOh1btpge6Dh+J2mAzBMi1gfLuPXvK3GqBB/DjqjC+UX
 G+ajkR0TnuEas/hSAGnVH3uQAcAvIIlUG9Q8o2EdG+hD+G2s9sw+h+gpMDJwZdJ4TqrVbTwOkFA
 R2VhDxhW8xdJmwq6GAEL0KpKc8FHk4CBHDS31MEbFC831BqNGtRZqHUjzmpKqEmOfodJ+cJAXt1
 dZMnDLDrENBxl7/6FJhk+kQyuhO+hcT4M5uGNvfDPfLfOIUoYgmcyDcbC7Jrj/rZwTNS9KmTCOo
 gIKJD0PorkENjkG3VRQ==
X-Proofpoint-GUID: AcCDzN3iFvVZJEZV_tOXXvv4_e3JTfeE
X-Proofpoint-ORIG-GUID: AcCDzN3iFvVZJEZV_tOXXvv4_e3JTfeE
X-Authority-Analysis: v=2.4 cv=bYT+w+PB c=1 sm=1 tr=0 ts=6b29d9da cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=VwQbUJbxAAAA:8 a=QX4gbG5DAAAA:8 a=bC-a23v3AAAA:8 a=jlBtnrY7jg6A4fLNnAIA:9
 a=QEXdDO2ut3YA:10 a=AbAUZ8qAyYyZVLSsDulk:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX2gutQZFNajAe
 qyK93RvwDqVXrjKoiXcXD5bXpcH1Z0x2V0PS0+GVKl04OWU7V3EmpT0Zb4PKW50qMCnADt/E5p2
 lGItp60Dvrz7RE7Y1jjMHn2Rhnxb1Pw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 priorityscore=1501
 bulkscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 malwarescore=0 adultscore=0 suspectscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612220006

SGksDQoNCk9uIFRodSwgRGVjIDE3LCAyMDI2LCBTZWJhc3RpYW4gUmVpY2hlbCB3cm90ZToNCj4g
R2FkZ2V0IG1vZGUgZG9lcyBub3QgY29tZSBiYWNrIGF1dG9tYXRpY2FsbHkgd2hlbiByZXBsdWdn
aW5nIHRoZSBVU0ItQw0KPiBjYWJsZSBpbiBzd2FwcGVkIG9yaWVudGF0aW9uIGR1ZSB0byB0aGUg
aW52b2x2ZWQgUEhZIHJlc2V0Lg0KPiANCj4gVGhlIHByb2JsZW0gaXMgdGhhdCB0aGUgcG9ydCBl
bmRzIHVwIGluIFNTLkRpc2FibGVkIGR1cmluZyB0aGUgcmVzZXQgYW5kDQo+IGRvZXMgbm90IHJl
Y292ZXIgZnJvbSB0aGF0LiBBIGZhbGxpbmcgVkJVUyBlZGdlIGdlbmVyYXRlcyBhIGRpc2Nvbm5l
Y3QNCj4gZXZlbnQgYW5kIGR3YzMncyBkaXNjb25uZWN0IGhhbmRsZXIgdGhlbiBtb3ZlcyBpdCBi
YWNrIHRvIFJ4LkRldGVjdC4NCj4gU3VjaCBhbiBlZGdlIGNhbiBmb3IgZXhhbXBsZSBiZSBnZW5l
cmF0ZWQgYnkgZm9yY2luZyB0aGUgc29mdHdhcmUNCj4gY29udHJvbGxlZCBQSFkgVkJVUyBzaWdu
YWwuDQo+IA0KPiBCdXQgaGF2aW5nIHRvIGZvcmNlIFZCVVMgb24sIHRoZW4gb2ZmIGFuZCB0aGVu
IGJhY2sgb24gYWdhaW4gbWFrZXMgbm8NCj4gc2Vuc2Ugd2hlbiB3ZSBjYW4ganVzdCBicmluZyB0
aGUgc3RhdGUgbWFjaGluZSBpbnRvIGEgZ29vZCBzdGF0ZQ0KPiBtYW51YWxseS4gVGhpcyBhbHNv
IGF2b2lkcyB0aGUgbmVjZXNzYXJ5IHdhaXQgdGltZXMgZm9yIHRoZSBWQlVTDQo+IGNoYW5nZXMu
DQoNClRoaXMgZGVzY3JpcHRpb24gc291bmRzIGxpa2UgYW4gb3B0aW1pemF0aW9uIHRvIGF2b2lk
IFZCVVMgdG9nZ2xlIGRlbGF5DQpyYXRoZXIgdGhhbiBhIGZpeCwgYnV0IHRoZSBmaXJzdCBwYXJ0
IHNvdW5kcyBsaWtlIHJlYWwgYnVnLg0KDQpTbyB3aGF0IGFjdHVhbGx5IGZhaWxzPyBObyBlbnVt
ZXJhdGlvbiBhdCBhbGw/IFNwZWVkIGZhbGxiYWNrPw0KDQpXaHkgZG9lc24ndCB0aGUgUnguRGV0
ZWN0IHJlcXVlc3QgZnJvbSB0aGUgZGlzY29ubmVjdCBoYW5kbGVyIHRha2UgY2FyZQ0Kb2YgdGhp
cyBvbiB1bnBsdWc/IERvZXMgdGhlIHBoeSByZXNldCBoYXBwZW4gYWZ0ZXIgdGhlIGRpc2Nvbm5l
Y3Qgd2FzDQphbHJlYWR5IGhhbmRsZWQgKGllLiB3aGVuIHJlcGx1Zyk/DQoNCj4gDQo+IEFkZCBh
IG5ldyBoZWxwZXIgZnVuY3Rpb24gdG8gdGhlIGR3YzMgY29yZSBmb3IgdGhpcywgc28gdGhhdCB0
aGUgZ2x1ZQ0KPiBjb2RlIGRvZXMgbm90IG5lZWQgdG8gcG9rZSBpbnRvIGR3YzMgZ2FkZ2V0IGlu
dGVybmFscyBhbmQgdGhlDQo+IHJlcXVpcmVtZW50cyBhcmUgZG9jdW1lbnRlZC4NCj4gDQo+IEZp
eGVzOiAyMzIyM2M1YzQxYjAgKCJ1c2I6IGR3YzM6IHJvY2tjaGlwOiBhZGQgVVNCRFAgUEhZIHJl
c2V0IHF1aXJrIikNCj4gU2lnbmVkLW9mZi1ieTogU2ViYXN0aWFuIFJlaWNoZWwgPHNlYmFzdGlh
bi5yZWljaGVsQGNvbGxhYm9yYS5jb20+DQo+IC0tLQ0KPiBJbiB2MTkgb2YgdGhlIFJvY2tjaGlw
IGdsdWUgZHJpdmVyIEkndmUgZHJvcHBlZCB0aGUgZ2FkZ2V0IG1vZGUgZml4IHRvDQo+IHNwZWVk
IHVwIHByb2Nlc3Npbmcgb2YgdGhlIG1haW4gcHJvYmxlbSBmaXguIFRoZSBnYWRnZXQgbW9kZSBm
aXgNCj4gY29udGFpbmVkIGluIFt2MThdIHdhcyBjb21wbGV0ZWx5IGRpZmZlcmVudCBmcm9tIHRo
aXMgZml4LCBhcyBJIGZpZ3VyZWQNCj4gb3V0IHRoZSBhY3R1YWwgcm9vdCBjYXVzZSBpbiB0aGUg
bWVhbnRpbWUgKHNlZSBwYXRjaCBkZXNjcmlwdGlvbikuDQo+IA0KPiBbdjE4XSBodHRwczovL3Vy
bGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMDIxLWI0
LXJvY2tjaGlwLWR3YzMtcm9ja2NoaXAtZ2x1ZS12MTgtNy02MDAwMGQwM2ZjYTJAY29sbGFib3Jh
LmNvbS9fXzshIUE0RjJSOUdfcGchY2MyNGpOaFRRWm03MDZPNnd1SVBOc2w3Rk9JTTRSa19ER05X
WDdqbjZMQ2FNUFVPTVlvckpFX3RuREZpYVI2ejlhaDZTUThicGRTd19jX3hzN2ZvRnBwcVJDRWN1
MEFQRUEkIA0KPiANCj4gQ29uc2lkZXJpbmcgdGhlIHBhdGNoIGlzIGRpZmZlcmVudCBJIHN0YXJ0
ZWQgYXQgUEFUQ0h2MSBhZ2Fpbi4gSU1ITyBpdA0KPiBpcyBzb21ldGhpbmcgZm9yIHRoZSA3LjUg
Y3ljbGUgKGkuZS4gZml4ZXMgYnJhbmNoKQ0KPiANCj4gSSB3aWxsIHdvcmsgb24gdGhlIG90aGVy
IGNvbW1lbnRzIG9uIHYxOSBwb3N0LXdvcmsgc2VwYXJhdGVseSwgYXMgdGhlc2UNCj4gYXJlIGZp
bmUgZm9yIHRoZSBub3JtYWwgKGZvci1uZXh0IGJyYW5jaCkgYW5kIGluZGVwZW5kZW50IG9mIHRo
aXMgZml4Lg0KPiBCdXQgdGhlIFNhc2hpa28gZmVlZGJhY2sgbmljZWx5IHNob3dzIGl0IHdvdWxk
IGJlIGdvb2QgdG8gaGF2ZSB0aGUNCj4gX19tdXN0X2hvbGQgYW5ub3RhdGlvbnMgZm9yIHNvbWUg
YmV0dGVyIGxvY2tpbmcgYW5hbHlzaXMgOikNCj4gDQo+IFRlc3Rpbmcgd2FzIGRvbmUgb24gQXJt
U29tIFNpZ2UgNSB3aXRoIFVTQiBnYWRnZXQgbmV0d29yayBleHBvc2VkLiBJJ3ZlDQo+IHRyaWVk
IFVTQjMgY2FibGUgaW4gYm90aCBkaXJlY3Rpb25zLCBVU0IyIGNhYmxlcyBpbiBib3RoIGRpcmVj
dGlvbnMsDQo+IGJhY2sgdG8gVVNCMyBhbmQgYWxsIHdvcmsgYXQgdGhlIGV4cGVjdGVkIHNwZWVk
LiBJIGFsc28gdGVzdGVkIGFkZGluZw0KPiB3aXRoICdtYXhpbXVtLXNwZWVkID0gImhpZ2gtc3Bl
ZWQiOycgYWRkZWQgaW4gRFQgYW5kIHRoYXQgYWxzbyB3b3Jrcy4NCj4gDQo+IENoYW5nZXMgaW4g
djM6DQo+IC0gTGluayB0byB2MjogaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHBzOi8v
cGF0Y2gubXNnaWQubGluay8yMDI2MTIxNi1kd2MzLXJvY2tjaGlwLWZpeC1nYWRnZXQtYWZ0ZXIt
cmVzZXQtdjItMS00MmQ3Zjg4OTk3MzlAY29sbGFib3JhLmNvbV9fOyEhQTRGMlI5R19wZyFjYzI0
ak5oVFFabTcwNk82d3VJUE5zbDdGT0lNNFJrX0RHTldYN2puNkxDYU1QVU9NWW9ySkVfdG5ERmlh
UjZ6OWFoNlNROGJwZFN3X2NfeHM3Zm9GcHBxUkNIenIxNGJxdyQgDQo+IC0gQ2hlY2sgRENGRyBm
b3IgU3VwZXJTcGVlZCwgYXMgbGluayBzdGF0ZSA0IG1lYW5zIERpc2Nvbm5lY3RlZCBpbg0KPiAg
IEhTL0ZTIChTYXNoaWtvKQ0KPiAtIFJldHVybiBzZXRfbGlua19zdGF0ZSgpIGVycm9yIGFuZCB3
YXJuIGluIHRoZSBnbHVlIGRyaXZlciAoU2FzaGlrbykNCj4gLSBNb3ZlIGdsdWUuaCBkZWNsYXJh
dGlvbiBvdXQgb2YgdGhlIHNraXBfY29yZV9pbml0X21vZGUgc2VjdGlvbg0KPiAgIChTYXNoaWtv
KQ0KPiAtIEZvciB0aGUgU2FzaGlrbyByYWNlIGNvbmRpdGlvbiwgc2VlIGxhc3QgcG9pbnQgZnJv
bSB2MiBjaGFuZ2VzDQo+IA0KPiBDaGFuZ2VzIGluIHYyOg0KPiAtIExpbmsgdG8gdjE6IGh0dHBz
Oi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEyMTUt
ZHdjMy1yb2NrY2hpcC1maXgtZ2FkZ2V0LWFmdGVyLXJlc2V0LXYxLTEtNDA0ZTE4NTEzYmEyQGNv
bGxhYm9yYS5jb21fXzshIUE0RjJSOUdfcGchY2MyNGpOaFRRWm03MDZPNnd1SVBOc2w3Rk9JTTRS
a19ER05XWDdqbjZMQ2FNUFVPTVlvckpFX3RuREZpYVI2ejlhaDZTUThicGRTd19jX3hzN2ZvRnBw
cVJDR1VROVZNc0EkIA0KPiAtIENoZWNrIERXQzNfR1NUUyByZWdpc3RlciBpbnN0ZWFkIG9mIGN1
cnJlbnRfZHJfcm9sZSAoU2FzaGlrbykNCj4gLSBDaGVjayB0aGF0IHN0YXRlIGlzIERXQzNfTElO
S19TVEFURV9TU19ESVMgKFNhc2hpa28pDQo+IC0gQ3JlYXRlIGEgZHdjMyBoZWxwZXIgZnVuY3Rp
b24gZm9yIHRoZSBzdGF0ZSByZWNvdmVyeSAoU2FzaGlrbykNCj4gLSBObyBzcGVjaWFsIGhhbmRs
aW5nIGZvciBkaXNhYmxlZC9mYWlsZWQgUEhZIChTYXNoaWtvKSwgYXMgdGhlDQo+ICAgU1MuRGlz
YWJsZWQgY2hlY2sgbGltaXRzIHRoaXMgdG8gbGlua3MgdGhhdCBhcmUgYWxyZWFkeSBzdHVjaw0K
PiAtIERvIG5vdCBmaXggcmFjZSBjb25kaXRpb24gcmVwb3J0ZWQgYnkgU2FzaGlrbywgdGhpcyBp
cyBhIHByZS1leGlzdGluZw0KPiAgIGlzc3VlIGluIGR3YzNfZ2FkZ2V0X3J1bl9zdG9wKCksIHRo
YXQgc2hvdWxkIGJlIGZpeGVkIHNlcGFyYXRlbHkNCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9kd2Mz
L2NvcmUuaCAgICAgICAgICB8ICAzICsrKw0KPiAgZHJpdmVycy91c2IvZHdjMy9kd2MzLXJvY2tj
aGlwLmMgfCAgNSArKysrKw0KPiAgZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYyAgICAgICAgfCAy
NCArKysrKysrKysrKysrKysrKysrKysrKysNCj4gIGRyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5oICAg
ICAgICAgIHwgMTcgKysrKysrKysrKysrKysrKysNCj4gIDQgZmlsZXMgY2hhbmdlZCwgNDkgaW5z
ZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5oIGIv
ZHJpdmVycy91c2IvZHdjMy9jb3JlLmgNCj4gaW5kZXggNzU3MTViN2U4NWNjLi5jNjAwZTI3MDI0
ZTMgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5oDQo+ICsrKyBiL2RyaXZl
cnMvdXNiL2R3YzMvY29yZS5oDQo+IEBAIC0xNzE1LDYgKzE3MTUsNyBAQCB2b2lkIGR3YzNfZ2Fk
Z2V0X2V4aXQoc3RydWN0IGR3YzMgKmR3Yyk7DQo+ICBpbnQgZHdjM19nYWRnZXRfc2V0X3Rlc3Rf
bW9kZShzdHJ1Y3QgZHdjMyAqZHdjLCBpbnQgbW9kZSk7DQo+ICBpbnQgZHdjM19nYWRnZXRfZ2V0
X2xpbmtfc3RhdGUoc3RydWN0IGR3YzMgKmR3Yyk7DQo+ICBpbnQgZHdjM19nYWRnZXRfc2V0X2xp
bmtfc3RhdGUoc3RydWN0IGR3YzMgKmR3YywgZW51bSBkd2MzX2xpbmtfc3RhdGUgc3RhdGUpOw0K
PiAraW50IGR3YzNfZ2FkZ2V0X3JlY292ZXJfc3NfbGluayhzdHJ1Y3QgZHdjMyAqZHdjKTsNCg0K
VGhpcyBpcyBhbHNvIGluIGdsdWUuaC4gQ2FuIHdlIHJlbW92ZSB0aGlzIGR1cGxpY2F0ZT8NCg0K
PiAgaW50IGR3YzNfc2VuZF9nYWRnZXRfZXBfY21kKHN0cnVjdCBkd2MzX2VwICpkZXAsIHVuc2ln
bmVkIGludCBjbWQsDQo+ICAJCXN0cnVjdCBkd2MzX2dhZGdldF9lcF9jbWRfcGFyYW1zICpwYXJh
bXMpOw0KPiAgaW50IGR3YzNfc2VuZF9nYWRnZXRfZ2VuZXJpY19jb21tYW5kKHN0cnVjdCBkd2Mz
ICpkd2MsIHVuc2lnbmVkIGludCBjbWQsDQo+IEBAIC0xNzM0LDYgKzE3MzUsOCBAQCBzdGF0aWMg
aW5saW5lIGludCBkd2MzX2dhZGdldF9nZXRfbGlua19zdGF0ZShzdHJ1Y3QgZHdjMyAqZHdjKQ0K
PiAgc3RhdGljIGlubGluZSBpbnQgZHdjM19nYWRnZXRfc2V0X2xpbmtfc3RhdGUoc3RydWN0IGR3
YzMgKmR3YywNCj4gIAkJZW51bSBkd2MzX2xpbmtfc3RhdGUgc3RhdGUpDQo+ICB7IHJldHVybiAw
OyB9DQo+ICtzdGF0aWMgaW5saW5lIGludCBkd2MzX2dhZGdldF9yZWNvdmVyX3NzX2xpbmsoc3Ry
dWN0IGR3YzMgKmR3YykNCj4gK3sgcmV0dXJuIDA7IH0NCj4gIA0KPiAgc3RhdGljIGlubGluZSBp
bnQgZHdjM19zZW5kX2dhZGdldF9lcF9jbWQoc3RydWN0IGR3YzNfZXAgKmRlcCwgdW5zaWduZWQg
aW50IGNtZCwNCj4gIAkJc3RydWN0IGR3YzNfZ2FkZ2V0X2VwX2NtZF9wYXJhbXMgKnBhcmFtcykN
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jIGIvZHJpdmVy
cy91c2IvZHdjMy9kd2MzLXJvY2tjaGlwLmMNCj4gaW5kZXggMjViZjI3OTRjMWZjLi5lNzc3NmRm
ZWRlYmQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jDQo+
ICsrKyBiL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jDQo+IEBAIC01OCw2ICs1OCw3
IEBAIHN0YXRpYyB2b2lkIGR3YzNfcm9ja2NoaXBfcGh5X3Bvc3RfcmVzZXQoc3RydWN0IGR3YzNf
cm9ja2NoaXAgKmR3Y19yaywgaW50IHBvcnQpDQo+ICB7DQo+ICAJc3RydWN0IGR3YzMgKmR3YyA9
ICZkd2NfcmstPmR3YzsNCj4gIAl1MzIgcmVnOw0KPiArCWludCByZXQ7DQo+ICANCj4gIAlzY29w
ZWRfZ3VhcmQoc3BpbmxvY2tfaXJxc2F2ZSwgJmR3Yy0+bG9jaykgew0KPiAgCQlkd2NfcmstPnBo
eV9yZXNldF9hY3RpdmUgJj0gfkJJVChwb3J0KTsNCj4gQEAgLTY2LDYgKzY3LDEwIEBAIHN0YXRp
YyB2b2lkIGR3YzNfcm9ja2NoaXBfcGh5X3Bvc3RfcmVzZXQoc3RydWN0IGR3YzNfcm9ja2NoaXAg
KmR3Y19yaywgaW50IHBvcnQpDQo+ICAJCQlyZWcgPSBkd2MzX3JlYWRsKGR3YywgRFdDM19HVVNC
M1BJUEVDVEwocG9ydCkpOw0KPiAgCQkJcmVnICY9IH5EV0MzX0dVU0IzUElQRUNUTF9QSFlTT0ZU
UlNUOw0KPiAgCQkJZHdjM193cml0ZWwoZHdjLCBEV0MzX0dVU0IzUElQRUNUTChwb3J0KSwgcmVn
KTsNCj4gKw0KPiArCQkJcmV0ID0gZHdjM19nYWRnZXRfcmVjb3Zlcl9zc19saW5rKGR3Yyk7DQo+
ICsJCQlpZiAocmV0KQ0KPiArCQkJCWRldl93YXJuKGR3Yy0+ZGV2LCAiZmFpbGVkIHRvIHJlY292
ZXIgU1MgbGluazogJWRcbiIsIHJldCk7DQo+ICAJCX0NCj4gIAl9DQo+ICANCj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMgYi9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5j
DQo+IGluZGV4IDcwMmNiYzg0NzVhOC4uODgxODhmNGQyOWZmIDEwMDY0NA0KPiAtLS0gYS9kcml2
ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQo+ICsrKyBiL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMN
Cj4gQEAgLTE0MCw2ICsxNDAsMzAgQEAgaW50IGR3YzNfZ2FkZ2V0X3NldF9saW5rX3N0YXRlKHN0
cnVjdCBkd2MzICpkd2MsIGVudW0gZHdjM19saW5rX3N0YXRlIHN0YXRlKQ0KPiAgCXJldHVybiAt
RVRJTUVET1VUOw0KPiAgfQ0KPiAgDQo+ICtpbnQgZHdjM19nYWRnZXRfcmVjb3Zlcl9zc19saW5r
KHN0cnVjdCBkd2MzICpkd2MpDQo+ICt7DQo+ICsJdTMyIHJlZzsNCj4gKw0KPiArCWxvY2tkZXBf
YXNzZXJ0X2hlbGQoJmR3Yy0+bG9jayk7DQo+ICsNCj4gKwlpZiAoIWR3Yy0+cHVsbHVwc19jb25u
ZWN0ZWQpDQo+ICsJCXJldHVybiAwOw0KPiArDQo+ICsJcmVnID0gZHdjM19yZWFkbChkd2MsIERX
QzNfR1NUUyk7DQo+ICsJaWYgKERXQzNfR1NUU19DVVJNT0QocmVnKSAhPSBEV0MzX0dTVFNfQ1VS
TU9EX0RFVklDRSkNCj4gKwkJcmV0dXJuIDA7DQo+ICsNCj4gKwlyZWcgPSBkd2MzX3JlYWRsKGR3
YywgRFdDM19EQ0ZHKTsNCj4gKwlpZiAoKHJlZyAmIERXQzNfRENGR19TUEVFRF9NQVNLKSA8IERX
QzNfRENGR19TVVBFUlNQRUVEKQ0KPiArCQlyZXR1cm4gMDsNCj4gKw0KPiArCWlmIChkd2MzX2dh
ZGdldF9nZXRfbGlua19zdGF0ZShkd2MpICE9IERXQzNfTElOS19TVEFURV9TU19ESVMpDQo+ICsJ
CXJldHVybiAwOw0KDQpDYW4geW91IGFkZHJlc3MgU2FzaGlrbydzIGNvbW1lbnQgcmVnYXJkaW5n
IHRoaXM6DQoNCiJya191ZHBoeV9wb3dlcl9vbigpIHJ1bnMgcmtfdWRwaHlfcnVuX3Jlc2V0X2hh
bmRsZXIodWRwaHksIGZhbHNlKSBib3RoDQpvbiBya191ZHBoeV9zZXR1cCgpL3JrX3VkcGh5X2lu
aXQoKSBlcnJvciB1bndpbmRzICh3aXRoIFBIWSByZXNldHMNCmFzc2VydGVkKSBhbmQgb24gNC1s
YW5lIERpc3BsYXlQb3J0IHJlaW5pdHMgd2hlcmUgdGhlIFUzIHBvcnQgc3RheXMNCmRpc2FibGVk
IGJlY2F1c2UgcmtfdWRwaHlfcnVuX3Jlc2V0X2hhbmRsZXIoKSBjaGVja3MgdWRwaHktPnN3X21v
ZGUNCmluc3RlYWQgb2YgdWRwaHktPm1vZGUuIg0KDQppZS4gU1MuRGlzYWJsZWQgaXMgYWxzbyB0
aGUgZXhwZWN0ZWQgc3RhdGUgd2hlbiB0aGUgcGh5IGlzbid0IGluIHVzYg0KbW9kZS4NCg0KPiAr
DQo+ICsJcmV0dXJuIGR3YzNfZ2FkZ2V0X3NldF9saW5rX3N0YXRlKGR3YywgRFdDM19MSU5LX1NU
QVRFX1JYX0RFVCk7DQo+ICt9DQo+ICtFWFBPUlRfU1lNQk9MX0dQTChkd2MzX2dhZGdldF9yZWNv
dmVyX3NzX2xpbmspOw0KPiArDQo+ICBzdGF0aWMgdm9pZCBkd2MzX2VwMF9yZXNldF9zdGF0ZShz
dHJ1Y3QgZHdjMyAqZHdjKQ0KPiAgew0KPiAgCXVuc2lnbmVkIGludAlkaXI7DQo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9kd2MzL2dsdWUuaCBiL2RyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5oDQo+
IGluZGV4IDZjMjdjZWRhZGY2Ni4uYzc3NjdhNzNkOGM3IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJz
L3VzYi9kd2MzL2dsdWUuaA0KPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dsdWUuaA0KPiBAQCAt
NjksNiArNjksMjMgQEAgaW50IGR3YzNfcG1fcmVzdW1lKHN0cnVjdCBkd2MzICpkd2MpOw0KPiAg
dm9pZCBkd2MzX3BtX2NvbXBsZXRlKHN0cnVjdCBkd2MzICpkd2MpOw0KPiAgaW50IGR3YzNfcG1f
cHJlcGFyZShzdHJ1Y3QgZHdjMyAqZHdjKTsNCj4gIA0KPiArLyoqDQo+ICsgKiBkd2MzX2dhZGdl
dF9yZWNvdmVyX3NzX2xpbmsgLSBSZXN0YXJ0IFN1cGVyU3BlZWQgbGluayBkZXRlY3Rpb24NCj4g
KyAqIEBkd2M6IFBvaW50ZXIgdG8gRFdDMyBjb250cm9sbGVyIGNvbnRleHQNCj4gKyAqDQo+ICsg
KiBNb3ZlcyB0aGUgbGluayBmcm9tIFNTLkRpc2FibGVkIGJhY2sgdG8gUnguRGV0ZWN0LCBpZiB0
aGUgY29udHJvbGxlcg0KPiArICogb3BlcmF0ZXMgaW4gZGV2aWNlIG1vZGUgY29uZmlndXJlZCBm
b3IgU3VwZXJTcGVlZCAob3IgZmFzdGVyKSB3aXRoIHRoZQ0KPiArICogcHVsbC11cHMgY29ubmVj
dGVkLiBPdGhlcndpc2UgdGhpcyBpcyBhIG5vLW9wLiBHbHVlIGRyaXZlcnMgY2FuIHVzZSB0aGlz
DQo+ICsgKiB0byByZWNvdmVyIHRoZSBsaW5rIGFmdGVyIHRoZSBVU0IzIFBIWSBoYXMgYmVlbiBy
ZXNldCBleHRlcm5hbGx5LCB3aGljaA0KPiArICogbWF5IGxlYXZlIHRoZSBsaW5rIGluIFNTLkRp
c2FibGVkIHdpdGhvdXQgdGhlIGNvbnRyb2xsZXIgZXZlciBsZWF2aW5nDQo+ICsgKiB0aGF0IHN0
YXRlIG9uIGl0cyBvd24uDQo+ICsgKg0KPiArICogTXVzdCBiZSBjYWxsZWQgd2l0aCBkd2MtPmxv
Y2sgaGVsZC4NCj4gKyAqDQo+ICsgKiBSZXR1cm46IDAgb24gc3VjY2VzcyBvciBpZiBub3RoaW5n
IGhhZCB0byBiZSBkb25lLCAtRVRJTUVET1VUIGlmIHRoZQ0KPiArICogY29udHJvbGxlciBkaWQg
bm90IGJlY29tZSByZWFkeSBmb3IgdGhlIGxpbmsgc3RhdGUgY2hhbmdlIHJlcXVlc3QuDQo+ICsg
Ki8NCj4gK2ludCBkd2MzX2dhZGdldF9yZWNvdmVyX3NzX2xpbmsoc3RydWN0IGR3YzMgKmR3Yyk7
DQoNClBsZWFzZSByZW5hbWUgdGhpcyB0byBzb21ldGhpbmcgbGlrZSBkd2MzX2dhZGdldF9yZXF1
ZXN0X3J4ZGV0ZWN0KCkuIFdlDQpoYXZlIFJlY292ZXJ5IGxpbmsgc3RhdGUgcmVxdWVzdCwgYW5k
IHdlIGRvbid0IHdhbnQgdG8gbWl4IHRoZSAyIHVwLg0KDQpUaGFua3MsDQpUaGluaA==
