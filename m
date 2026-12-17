Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497773;
	b=IiDuLw+LP2n6aT5vxeauo5xyDXPV1YmQaU5uJdwyjJdb63jmgCPZM/k+Fcmjp9+hv1MJ
	 9DeG7ozBDiPYROlaRRI1REdaSMqEEcySKD3tQjpKimCqGNS6hpDOJwXYjT2eOEBaYLsTl
	 iaxddHKV709kAD/31A1X3nMXZks5Yt56gJhSxLQJKPII60OWBw7r6BbWJSXg+x5rciosm
	 Es/bxn+9yKmDYmv/5AXwTnuhabl3WbpHtLGn2HgCBlhcHJ4jyO77CXBPXz+fhktr3h/vl
	 8pV4BGNL1p+7lcYE/uYS69QvyESJ0pdanFTQ8hdPgRxKGKEk0ogN5f54pe7ivEzCmSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497773;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=IB609JtHD6uORdRpZhT6kE9Cqcd8nDvZdVbGttpBdqs=;
	b=RcPDRIScVP2ACgyWSQyWyxJwyD7lRE2vQ/kihTjMoZIZxYjYiIJRyu+BPrsNXsZZYfyG
	 wB35v8A3NSHeJaqsc2dMAdmI2N9VaRtYrZbOFbEkKHBtDsz1zLk/293omUYxki6KzTq31
	 HjGgJlextD1sSz+oGtMw1AwWHTgXTvNODJyMftmanqfmj+WqGieif7UyM8pPfZdE9Il95
	 HCy5y6TiY7cOU0kEcv0NiQZcwnzZ8Vy6SlRdqyA7MYNx8AjGES4AepNzm8egBJsAUYYCP
	 OtCk1MeM0gULSFw6lhNZKO7eioyHrXd9zgSCGgR4+g9fJvpsNJ+B3nWO0wWC500nDRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b="Ctm/KdPv";
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FD4606A33E
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FD4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=Ctm/KdPv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1797497767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IB609JtHD6uORdRpZhT6kE9Cqcd8nDvZdVbGttpBdqs=;
	b=Ctm/KdPvLKGsGUtQhe2HSz+j34wLDh6I7PPccuQVdbmUuqfcXyhDj7t4PZCbbuco8zT9K3
	S/I2/YceSQvXPAgMB2/NNNrK/Un3iEMnPzXAR0cOvnPfHmwirpVeH6HMIWPrrEn/LYEuMq
	G0WZly52mkY3Sl8hSDD0Yy9/tIaP6s4sl445yQKXnGtcuebeA5r471RcZyiZK6JNUv8gvL
	0xBr4snflnXE3wl03lo/ifVabC+8g5KduUFhZKD4ymET7DKFUUDThxoJdrvvcE69TqWfAk
	PCV0HNhdrziEUHbP4IG5ekgnNB5mZuv+6u5lsLWn5c0K4Bj0UMG0V/qhC6rrnQ==
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011031.outbound.protection.outlook.com [52.101.52.31]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-157-wamJlBuvPGWDJE7Ui-oK9w-2; Thu,
 17 Dec 2026 08:56:04 +0000
X-MC-Unique: wamJlBuvPGWDJE7Ui-oK9w-2
X-Mimecast-MFC-AGG-ID: wamJlBuvPGWDJE7Ui-oK9w_1797497763
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1a4::6)
 by BY1PR84MB3863.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:a03:4a9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:56:02 +0000
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410]) by MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:56:00 +0000
From: "Hu, Yuran (CW)" <yuran.hu@hp.com>
To: "westeri@kernel.org" <westeri@kernel.org>
CC: "andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, "chunfeng.yun@mediatek.com"
	<chunfeng.yun@mediatek.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "Gagniuc, Alexandru" <alexandru.gagniuc@hp.com>,
	"Yu, Zhiwei (Thin Client Linux)" <zhiwei.yu@hp.com>
Subject: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Topic: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Index: AQHdjgPC1QzS7+M2tUOms9l8mD2Gqg==
Date: Thu, 17 Dec 2026 08:56:00 +0000
Message-ID: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US, zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1369:EE_|BY1PR84MB3863:EE_
x-ms-office365-filtering-correlation-id: 2a09bae0-b3a2-4459-e942-08df5c1b92a5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|19092799006|376014|366016|23010399003|261021123027099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|3023799007
x-microsoft-antispam-message-info: RgEz6ipfi3G15Bt1FjonV9fPqeNyNwY1zyysKNVyTfsRhJ5oc5SitRTULEzTeTGelsFaxFbiiyd/Z5NyUsseSrq+fUtomnsAcKYy9zQ3bC+JozWaTaGS9klGbAjL3RBwWiQsruGisibwsbAN4/iErvqcp9vnyhY2crMRM7TVumx53OQca4RhMbpVtA8zitmKym++NVJlwR8ib5sfAfbdXxiEQ06l+NHloH2jtC8vOsscUl1u0o8actOLWgjn/0wiSNTwb9Qepihh0TN1Z8WADH+HhBin4g9qe3zGOSedRJn2pwG2OLtuBiwv/rjGdMxyh5Wre5k6DNGd8t3RvVZ/dnV93pEIh99wemvZdVGHB7A4jKhJ1lIy6aizIrXWrWdPl7CcQlb8BiikpQn16upLm3JaAQS1u3LTzJK64UfxrGuxHch5D7R9XH24gLJ+fE0tqWFH5Fa6oqULcY0CfK9aCPcMucuPkZ4S7UfvPWJXE0bpBsvHvCUSS8VnAgtsk3As5JVYKeWPo9ZRTeWiyoKS1nJgF6+3mqw5LkWEWG9bLBJCGNt82TWS87DROc3+ufDWJwleK9zh0Gqzdio8li5QMBay/SmyRfhbkfTByKdtFokc81M3qQgRvkRtQm0oQCGNdhq7yKXwHz3ynyF8ObrfJPBCOb6OkVVyGyxLkj7H+3t/plaoYGerEjzXmLX1PylwMYZqEiEfkxnxtKWYYz7LhxnUiBK2ssj6lTDc24BrMeY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(261021123027099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(3023799007);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?HeQe3ZUqik5ArtdqPjr2yeIewSZQ6a3uJq8Q+nvidx8Q3RqUj88cRWmnDu?=
 =?iso-8859-1?Q?A3mQVlzgOGIWIwZNWSjrZnlIfzSaGMIljBC2O/WevxyqB6vSIxaRW0k5sV?=
 =?iso-8859-1?Q?aka8v7+RNVaiZ4DAJR2yy26G0bFsbvHavtPEW2U1HsiLa9rj44f6t264Nn?=
 =?iso-8859-1?Q?JekAsT394NGjYwMHBo8AjJSugQHEpvcx7O1N5LUbSUstOesDrxurLslZqJ?=
 =?iso-8859-1?Q?sLClx/dPQvRzJxvDS6XKSxpBTs6sw+pk4nzfMbIXDmsiFTwqkD9RtaEond?=
 =?iso-8859-1?Q?ziQGxuyvPTr1xQCFYn0eumJzwP+1RBsJoll9AlRcD+v+zGL0O8SyEczdVh?=
 =?iso-8859-1?Q?cdCXGnZl5Wen+Tfaqt4LZynPdMjIHJDSAgVc8+wFx7mGa+KW6xcSFpL2cZ?=
 =?iso-8859-1?Q?PbWdem/47924FkZiKbVEMIiJyjdo2NFoSQKTd+3WOXK6V/hA9W9QhltoxV?=
 =?iso-8859-1?Q?a00iLmc+Ee3FJFkWUWl23Kn3IL7AATqCTBWc3ANNp7iO/wC1/w0qjRs/Kc?=
 =?iso-8859-1?Q?RI+4vKRSicVBFvJmOzbKtmyWCuG663Mjjzu+YWVeQIhhS2OivGaRek+UUX?=
 =?iso-8859-1?Q?F0uea31/MfanwjBO5at3Q0Dbdcax02L6YxnUXROqrSl41XFQVYaphoOCV/?=
 =?iso-8859-1?Q?dgciDGWqkaDeSUwGUFzynD2NQovO6+hl6uCtx0/deN1cFTV7RAwSMJSdkC?=
 =?iso-8859-1?Q?C1ecMkKxnm8VYtd1r/MjLytqI5sUcJcEiEL51aKDH99cxX1tnbkvplx4wv?=
 =?iso-8859-1?Q?liDBsR1w/LyKnAC8oGispMHOmcVpxjiJzt5ZpBj5eHdWDN0PzFLAp910Hd?=
 =?iso-8859-1?Q?2aCif/iDtXmAS3NzRYL/q30kTtPRi9hQckfddkIMOXqd5dYPJVoUrct75v?=
 =?iso-8859-1?Q?kgN6BySm5d7vuF10vtw/f2bdBsXbflfZpmnTmsOTVsA6DyKb4oFDQ7uNoW?=
 =?iso-8859-1?Q?AdUmKxmktZ6M4qGDIdKXqsPA/sY+WUGa6InqBNZnSLH9oTOhBMLJ0sUR10?=
 =?iso-8859-1?Q?CnqVzk/wA/KtDGyIG/U+1EmEv3c9RZPR0hyMIcJcpfCR/HTfPIKb2w1CVl?=
 =?iso-8859-1?Q?DjYQ0CIRdi45CcNcBeRO8Btjej9nunyBQ88hoVLgWl8ITbxwQggrNApkw8?=
 =?iso-8859-1?Q?KO1GI0VZhJMaoKUtAzCEtQluo2pIjvzR445smz7BS7+Vx+nncBE1WLNT6E?=
 =?iso-8859-1?Q?Ptp9IGWFtE7+k/JarEmzfqdUpoJhCrdYSX+rDLH08IUfPzjVnDP32mbTC6?=
 =?iso-8859-1?Q?zD+RVl8SDqjUuqPKmwhOa/4nRJGaVcTc7wJzj9Vd4w/cEGOTNS6bPPpxcn?=
 =?iso-8859-1?Q?L8TbFwxySsovwibnwwnwx9cqvhBzOgiheFAb5uLgyF+aVtyPXyW+xlHBqJ?=
 =?iso-8859-1?Q?/+vRDYah7zgKyOvf2IqNzujdPU0BNskeDZMDfkzZ5Oc/rZJ+QCF+ZbhUre?=
 =?iso-8859-1?Q?ao/zHv6Nj56v+FMXJqAHQ3iZBbMiGoGI/JNJNztnpCeyIgxzNQmrqMBJNA?=
 =?iso-8859-1?Q?RoBmnBasPNAsaq10y9rT6DR5vKWlJPFwebeYIK1A0JJQN1xULGRF66nLrg?=
 =?iso-8859-1?Q?AOVimHQbB4X58oi5/+xghGmKKvZR5ZwoxbQ9TGnW7qtKhzEQHaKmH/jB7V?=
 =?iso-8859-1?Q?PRfUNwD+jlwlVxRtptp1H7DDq0gaDlZ2jVqsOLbqTAZV0thJY/exQvx9zc?=
 =?iso-8859-1?Q?CosEQIZS1g5lA3Y4faXHVAdCpZahpiM+SJmkJx78fChNxXZDrVGHyG12su?=
 =?iso-8859-1?Q?7lf1cB2UJNGOJH34xZS+AypXw=3D?=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hUxCdxKbM6j6xubGZK9YXUMKz7CQm3EWksmRGfAb5YZSuXa/JGM6WZtedELVEQ/7mLpZPJ2i+SjGph4tQcmaSkoGQtDDM7vOSmuMq4AGrVuMc+Om9mp6oI1ZxnKlhElmyc8xkPE80pkM27+DbZlltLikbHQjNcB4cPYNk1E04U0gjdD52gCKbdCBjbbl7LoW42AVoYMIHjcO5pi8v51TUGYmvFA0UVSiiEEUsoCf3wRqh3bmb6238Mgojf//QWlSCdzLbb7c0NZv5PgQrMP65NslcwBKK9D6f9aybBwzPI+vcXTXuygCldV5sWf8EhAKeUJknMzKde+fSQomx0iy6w==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a09bae0-b3a2-4459-e942-08df5c1b92a5
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 08:56:00.3564
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3c5QhIQ3+ju13lPBX9flt7TCnU0RL3VdeluVcS0XokQxLTa0HSdOJcdbk2lBvkxV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR84MB3863
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BdHITQGwOVaYAT45FY8HTqOJ2xPEkqaYjbqxzHAsSHI_1797497763
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

Resuming from s2idle can disconnect a USB4 dock that is still attached.=0AT=
his was reproduced on three AMD hosts spanning two SoC generations and=0Awi=
th two HP Thunderbolt 4 G6 dock models. The affected links enumerate=0A0x1d=
a0:0x8835 retimers at both the host and dock ends.=0A=0AOn the first resume=
 after retimer enumeration, the port reports=0ACONNECTING, drops back to UN=
PLUGGED for about 2.4 seconds, then reports=0ACONNECTING again before reach=
ing UP at about 4.1 seconds. After ten=0A100 ms polls, tb_switch_resume() h=
as already reported "lost during=0Asuspend, disconnecting" and torn down th=
e dock's USB3 tunnel. When the=0Adock is rediscovered, the retimers are sca=
nned again, so the next resume=0Arepeats the disconnect.=0A=0AAllow 60 poll=
s in total on system resume if the port starts training.=0AKeep polling thr=
ough a transient UNPLUGGED state, but return as soon as=0Athe link is up. A=
 port that never starts training still has the original=0Aten-poll limit. D=
o not select the longer timeout on wait_if_unplugged=0Aalone: XDomain lane =
bonding also sets it. Leave runtime resume and=0Ahotplug unchanged.=0A=0AOn=
 one affected system all ten patched resumes retained the USB3 tree.=0AThe =
three first resumes after separate enumerations took 4.16 seconds=0Ato reac=
h link-up; the other seven took 209-214 ms. When the cable was=0Aremoved du=
ring sleep, the port timed out after 1.04 seconds both with=0Aand without t=
he change.=0A=0AGitHub Copilot assisted with the log analysis, implementati=
on and test=0Aharness for the resume-only retry policy, and with this chang=
elog.=0A=0AFixes: 23dd5bb49d98 ("thunderbolt: Add suspend/hibernate support=
")=0ACc: stable@vger.kernel.org # 6.18+=0ASigned-off-by: Yuran Hu <yuran.hu=
@hp.com>=0A---=0ABased on the Thunderbolt fixes branch (v7.4-rc7). The hard=
ware tests=0Aabove used 6.18.54-based kernels. This upstream port was build=
-tested=0Aon x86_64 with CONFIG_USB4=3Dm and W=3D1, and its polling code wa=
s replayed=0Aagainst the recorded states. It has not been boot-tested on v7=
.4-rc7.=0A=0AThe fixes and mainline trees still have the ten-poll limit. Tw=
o changes=0Ain thunderbolt/next affect the same function:=0A=0A=09ae5a3d37e=
cdd ("thunderbolt: Increase the lane adapter link-up timeout value")=0A=09b=
43fe6385284 ("thunderbolt: Decouple the waiting time of TB_PORT_UNPLUGGED a=
nd TB_PORT_UP")=0A=0AReplaying next's poller on each of the three slow trac=
es returns 0 on=0Apoll 15, during the UNPLUGGED interval. The patched fixes=
 poller reaches=0AUP on poll 41. This patch is not a clean cherry-pick onto=
 next: a port=0Athere should keep next's short initial unplugged wait and a=
llow the=0Alonger backoff only after training starts on system resume.=0A=
=0AThe Fixes tag identifies the code that first treated the short port=0Ati=
meout as a lost downstream router on resume. It is not a bisection=0Aof a r=
etimer firmware or enumeration regression.=0A=0A drivers/thunderbolt/switch=
.c | 53 ++++++++++++++++++++----------------=0A 1 file changed, 29 insertio=
ns(+), 24 deletions(-)=0A=0Adiff --git a/drivers/thunderbolt/switch.c b/dri=
vers/thunderbolt/switch.c=0Aindex d22d8db8f890..be2809a03e95 100644=0A--- a=
/drivers/thunderbolt/switch.c=0A+++ b/drivers/thunderbolt/switch.c=0A@@ -48=
1,27 +481,12 @@ int tb_port_state(struct tb_port *port)=0A =09return phy.st=
ate;=0A }=0A=20=0A-/**=0A- * tb_wait_for_port() - wait for a port to become=
 ready=0A- * @port: Port to wait=0A- * @wait_if_unplugged: Wait also when p=
ort is unplugged=0A- *=0A- * Wait up to 1 second for a port to reach state =
TB_PORT_UP. If=0A- * wait_if_unplugged is set then we also wait if the port=
 is in state=0A- * TB_PORT_UNPLUGGED (it takes a while for the device to be=
 registered after=0A- * switch resume). Otherwise we only wait if a device =
is registered but the link=0A- * has not yet been established.=0A- *=0A- * =
Return:=0A- * * %0 - If the port is not connected or failed to reach=0A- * =
  state %TB_PORT_UP within one second.=0A- * * %1 - If the port is connecte=
d and in state %TB_PORT_UP.=0A- * * Negative errno - An error occurred.=0A-=
 */=0A-int tb_wait_for_port(struct tb_port *port, bool wait_if_unplugged)=
=0A+static int tb_port_wait_for_link(struct tb_port *port, bool wait_if_unp=
lugged,=0A+=09=09=09=09 bool system_resume)=0A {=0A-=09int retries =3D 10;=
=0A-=09int state;=0A+=09int max_polls =3D 10;=0A+=09int i, state;=0A+=0A =
=09if (!port->cap_phy) {=0A =09=09tb_port_WARN(port, "does not have PHY\n")=
;=0A =09=09return -EINVAL;=0A@@ -511,7 +496,7 @@ int tb_wait_for_port(struc=
t tb_port *port, bool wait_if_unplugged)=0A =09=09return -EINVAL;=0A =09}=
=0A=20=0A-=09while (retries--) {=0A+=09for (i =3D 0; i < max_polls; i++) {=
=0A =09=09state =3D tb_port_state(port);=0A =09=09switch (state) {=0A =09=
=09case TB_PORT_DISABLED:=0A@@ -542,9 +527,13 @@ int tb_wait_for_port(struc=
t tb_port *port, bool wait_if_unplugged)=0A =09=09=09=09return state;=0A=20=
=0A =09=09=09/*=0A-=09=09=09 * After plug-in the state is TB_PORT_CONNECTIN=
G. Give it some=0A-=09=09=09 * time.=0A+=09=09=09 * A link can appear unplu=
gged between training attempts=0A+=09=09=09 * on resume. Allow six seconds =
in total once training=0A+=09=09=09 * starts, without restarting the timeou=
t on each poll.=0A =09=09=09 */=0A+=09=09=09if (system_resume && state =3D=
=3D TB_PORT_CONNECTING)=0A+=09=09=09=09max_polls =3D 60;=0A+=0A =09=09=09tb=
_port_dbg(port,=0A =09=09=09=09    "is connected, link is not up (state: %d=
), retrying...\n",=0A =09=09=09=09    state);=0A@@ -557,6 +546,19 @@ int tb=
_wait_for_port(struct tb_port *port, bool wait_if_unplugged)=0A =09return 0=
;=0A }=0A=20=0A+/**=0A+ * tb_wait_for_port() - wait for a port to become re=
ady=0A+ * @port: Port to wait for=0A+ * @wait_if_unplugged: Wait also when =
the port is unplugged=0A+ *=0A+ * Return: %1 if the link is up, %0 if unplu=
gged or not up within one=0A+ * second, or a negative errno on failure.=0A+=
 */=0A+int tb_wait_for_port(struct tb_port *port, bool wait_if_unplugged)=
=0A+{=0A+=09return tb_port_wait_for_link(port, wait_if_unplugged, false);=
=0A+}=0A+=0A /**=0A  * tb_port_add_nfc_credits() - add/remove non flow cont=
rolled credits to port=0A  * @port: Port to add/remove NFC credits=0A@@ -35=
40,6 +3542,9 @@ static void tb_switch_check_wakes(struct tb_switch *sw)=0A =
 * wakes occurred during suspend. Disables all wakes, except USB4 wake of=
=0A  * upstream port for USB4 routers that shall be always enabled.=0A  *=
=0A+ * On system resume, allow up to six seconds for a downstream link that=
=0A+ * starts training. A port that stays unplugged keeps the one-second wa=
it.=0A+ *=0A  * Return: %0 on success, negative errno otherwise.=0A  */=0A =
int tb_switch_resume(struct tb_switch *sw, bool runtime)=0A@@ -3609,7 +3614=
,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)=0A =09=09if =
(!tb_port_resume(port))=0A =09=09=09continue;=0A=20=0A-=09=09if (tb_wait_fo=
r_port(port, true) <=3D 0) {=0A+=09=09if (tb_port_wait_for_link(port, true,=
 !runtime) <=3D 0) {=0A =09=09=09tb_port_warn(port,=0A =09=09=09=09     "lo=
st during suspend, disconnecting\n");=0A =09=09=09if (tb_port_has_remote(po=
rt))=0A=0Abase-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24=0A
