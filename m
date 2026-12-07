Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660199;
	b=GGdCZbNOys9jo8aiYhrEZDJ+b7+T6H1PvgdNLP+L9M0tWY14wvjOPPL72EhT8pTmczFp
	 ZcTUrUc4u8yeXKHRqaZ5AS0npss8fVn8Qglitt40b3mv8hGtRA45ynlKaxDN+jc6j5/74
	 RjtR45YIDFXTq+/w2PM082KNDYiA3Sl9DDQ8O5fR20FEHQS7VSOH1Q8uvv2UvparCmq2J
	 FB22o+ka1cbo7UnVZypw9zzSmRg6RePe95fnum6XRHqEFli+NMicB5hdn83ThirLu7N1e
	 uwepWxcYYJ4XrKRblCwgCOe9W8hFngs/4kOsU3Th6qpw7xvUB4VCWizWakYUjYuKntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
	b=CMvNtRbox/LsoovIgu6Js5aQaZCdA2u6N5tEWhFv1JF8Iu9RW9dPioRLRKB1TeQx7hat
	 VATlYBZtutvjetfPxabUVCZ91eV6a3LqY4+CCsMVl4kaZ8/1hyC8ML2pW51jH7T4/PcKH
	 MnbOCIuEEXP0Pys8MHzNiazjjN/DmZ6vjoAK4HD65+EC9nUPfxHX+NlK6e+ql9Nmhg733
	 2hrKXoRAsE1Y0BxrTEsheBt0hm7sY17NTEAUDlyxYBS/2t1yNXF9M3co2ag6peNBKV/0B
	 l3GADNm91obYvXpYjbWeYHQLVgGnhKu79rI0EVV9ThI1tl8UUYs5GIFuY5zHXJ7EG5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDBdX369;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T00MmION;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD7E606A337
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD7E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDBdX369;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T00MmION
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FX9ar1523341
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 16:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SsAqMywkzmMfB7AQzRW1C5
	yZM7+fJIJB2ipFFujHG/g=; b=kDBdX369XGBlUqAMAY5bKmEvZMw9SzBY9cjeIm
	MVsXFgnWk4+lxnpMxQCXuAtrEujqAzcqJiynH4kJeaVl48bu0/t4szfdUUE3b6Lx
	MqIwAWqDzJn7MzMJ7YjpCK5BxqPviNnVHm8cBehiVGkOmuCuh58YPnsfPyQGTsHD
	5GJmjFGZ62F26w6Hs2tATCVc90yd1osjFdRXZw+mMCquqqWWKuSlIc2jr0/9OQdu
	uC2inWOmZrmkB1ewjdEMOUYVR/6qw0Ry7/6aROY5oVecEkTOcJt8xlM2lGVPszBA
	knbgyJg9piCJP1bYSqGM7ngmmhgZAYvOokDQDHTKVSha13tQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9jfwv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 16:16:36 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99ebf2756e9so387219241.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 08:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660196; x=1797264996; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
        b=T00MmIONHSa6WFtRE7ea2YqwEF8IUdCo/JVFi6Ipgbp0L2aPIUKpNWk2OeZhg7ceab
         sZoQVoqeh4yb3xjDi9St83eiTPUE+7CFwyY8Z9qLTz5ISiTJFAkthkKf8nYnuzWLOqj2
         H1EfClIo6UW4W1lksOrkdErCQm/iN+87hWL1TkrHDn1tAGcRwzhAWEwqkWfvFdnz7saE
         +20pFreDfhfTgHgvIAezLwAx7ExMzE9Pidkh8fciqKH7DuV+b0ULxjo8N/g5XMyxP1F4
         QhCC3/L4cfCzzjDTgvdVpmF5aIwAcgDBrN7zXjCI8xVGSEq1KUgefp/kBniHl1MXj2zH
         JuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660196; x=1797264996;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SsAqMywkzmMfB7AQzRW1C5yZM7+fJIJB2ipFFujHG/g=;
        b=JLzPSXMvznuf7hQA2crU19LHJiKSDY+NdtqN5jDKaqvAEd7DGVBXL+QOPYVW5dMqxL
         o9GXNmtTXa5dbLypC4KgZREG1xXD6yLX/kh5aV2Mx04jYxJ/W/Aw2iiTthJp2iKr/SoT
         xZVSfHrgfOdY30r7fcVSDziuelZfHvHJooT341U0mKf7qxGMNhumvv2Rl4Vcop9Fd8lM
         b7HaA+dAAMQBjVcsa1yUCuNtWs61wynkJo+PzsI8u7CruQbkuNYnqbh6dQyZBHJzdBxP
         2dOC/8I50++qvcjW8GBSW2qWZ651ABhrpZImpuPMnnAHBOEduPHMi/rc3CFO9GO/hR70
         2/FA==
X-Forwarded-Encrypted: i=1; AL+hErHS+N7ZF0U68oMSp6Fxsd2meGXdQltHRd4DtGk6ZIkl3BI5FURy0SjuSkZyPJR69rYnKD2vXaf31Cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6n+aAOTbjrjuzHgROJJV60LG2UoLAKgkhpdtN0sTbvHctucJG
	XzGTNHAyDblKleoMAPQlmjL/IoOCkrKcZ/73/MAN1RbPY5VLOShm8dngteZgoyASjV7MPKF/4S/
	N1+nxN7EfWsCP8Q02a78IhJdXg/C/YblsBJwl/DkmZ49JRRS7+mlAkTtoauanBrI=
X-Gm-Gg: AZFdTZf41emHGRdFK6fq8uufvS75nwBwJ40qD794nt7rA32T8D4iD9SUlwAvzDhwnlm
	znswBvkkZXyXZf9oxOBX64e2SaG/SIKJn8KGp123NlZKxvJrinru0uvQVpjJrD0DbByLKmurWBC
	a3jLpbU74IQq1tRrL0m2RuB8BhKc14iHU267FqfI0MkB86p9Z22LaD/VUY26R6Usx47kQv2S0Zg
	UDsmPEFB4qumT2hUmtpFyz7K2Okb7YSwmt89ROYhbIOLx3IrioLRiJMD9/FJf4fw/rPTFnxY3nI
	n5iTv/G3u4OUkKEyUwS41bxbnPMvoJYcamAI2TISHPYQ9iz8tb4z6cDXpm+79RRGuSXlTg2LuS4
	UsUUEsNBch1JQ1YF3ecrbDnX/Ngv65o8zH1SX4SRGats/L7CmbN6TKwD8eM1f8W5hNMjpdNCnKV
	qX38tazmW9zAagHDRs7WRMrzbHV6mHWE2pE/ENSmMbt0uRczEY74J5dBva93VxzmLUECXEFTRHU
	N4=
X-Received: by 2002:a05:6102:32d0:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7db1fa8ebc5mr3155976137.0.1796660195868;
        Mon, 07 Dec 2026 08:16:35 -0800 (PST)
X-Received: by 2002:a05:6102:32d0:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7db1fa8ebc5mr3155938137.0.1796660195330;
        Mon, 07 Dec 2026 08:16:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm23718451f8f.13.2026.12.07.08.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:34 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 17:16:33 +0100
Subject: [PATCH] net: wwan: core: don't expose ports before their driver is
 ready
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7WUBFEEV0EMIXHBDAE5tLRCu
 TuBjm/4/4BIwhShLQ4Q+nDkJWToRwFusmEkZJ8NRpmnNqrGfbcB10U2FLL+h+SqQZeNqsrGQa5
 WoRd/72PX/x3fw0xuuzaQ0gnOE9OOcwAAAA==
X-Change-ID: 20261207-wwan-port-ready-ec5b1390539c
To: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Stephan Gerhold <stephan@gerhold.net>,
        Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: netdev@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-usb@vger.kernel.org, stable@vger.kernel.org,
        Sashiko AI <sashiko-bot@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfXwdMsFCg5mvva
 F95cYvERdrVY0Cnw7EWKR3QD2CrSCHXoZ0OR+wKyezD17c2Gl8fAmOvjii+8OdNZSyHuHF2ev0A
 VlVeewYdTAeZ1scZF79PMM0RuNEkR206qHZhDqDP989Yljltcyi6qw40wI7cUcq52B1DpQLGikE
 SoXpU5mp0bJLvvUy+n6wRIZBENxaM2MxqLHwn0isi4X6jsWXhraRbj7E4Dc1WocjKsletc3kf0G
 jORh94tnx/2Z7ruQPwd0/PraTG87p/Uq0RfVzoEWUdiqZv4PEWZBr54k5TZzsEYpA024kluA9A8
 ECKQdtbsqThawamqLnuBBAsvtAs1Yng2zaVQNzeD5PwrNQqmTVjZRkiSLdHVMh/mjPHWVKagO0X
 w8WwyrWGi5uIEGQhIa+Yh5UvyClK3Awnd5bU43QuskC9HGf9dHgIp3ae2TAvr1FWr7yxyViDFdW
 tt6895RkPgAalta0Exw==
X-Proofpoint-ORIG-GUID: 2bSvMTBHWlOtiosDs5oJkTCfciLI-FLB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfXxau/dwwkEdtk
 YTmhOoNKek25qpEkxilJ+eKF1txSk5m03yp5lJE6FfveabPsYxl6DyjP/vPuhISzWSTqw0FlVQ/
 8WZGWBNzcsdaJeuwD7ygGZoYOEQRfJQ=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16dbe4 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DP2uQqxwuCeM8S3-8aQA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 2bSvMTBHWlOtiosDs5oJkTCfciLI-FLB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070054

Since it was added, wwan_create_port() registers the port device, so the
port can be opened and started before the function returns. Port drivers
only store the returned port pointer after that, and their RX and TX
completion paths read it from that field. A port opened in this window
can complete a transfer while the field is still NULL, e.g. in
mhi_wwan_ctrl:

CPU 0                               CPU 1
=====                               =====
mhi_wwan_ctrl_probe()
  port = wwan_create_port();
                                    open()
                                    write() -> mhi_wwan_ctrl_tx()
                                    mhi_ul_xfer_cb()
                                      port = mhiwwan->wwan_port;
                                      wwan_port_txon(port); // NULL deref
  mhiwwan->wwan_port = port;

All in-tree callers follow the same pattern: mhi_wwan_ctrl and cdc-wdm in
their TX completion and RX paths, rpmsg_wwan_ctrl, iosm and t7xx in their
RX paths, and wwan_hwsim in its NMEA emulator.

Add wwan_port_set_ready(), which the driver calls once it has finished
setting up the port. Until then, opening the port fails with -EAGAIN and
its ADD uevent is held back, so userspace waiting for the uevent never
sees a port that is not ready.

Call wwan_port_set_ready() from all port drivers once the port driver is
ready (e.g the port pointer is stored).

Fixes: 9a44c1cc6388 ("net: Add a WWAN subsystem")
Cc: stable@vger.kernel.org
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wwan/iosm/iosm_ipc_port.c  |  3 +++
 drivers/net/wwan/mhi_wwan_ctrl.c       |  2 ++
 drivers/net/wwan/rpmsg_wwan_ctrl.c     |  2 ++
 drivers/net/wwan/t7xx/t7xx_port_wwan.c |  2 ++
 drivers/net/wwan/wwan_core.c           | 32 ++++++++++++++++++++++++++++++++
 drivers/net/wwan/wwan_hwsim.c          |  2 ++
 drivers/usb/class/cdc-wdm.c            |  2 ++
 include/linux/wwan.h                   | 14 ++++++++++++++
 8 files changed, 59 insertions(+)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_port.c b/drivers/net/wwan/iosm/iosm_ipc_port.c
index 021349a78884..e8e3fe813138 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_port.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_port.c
@@ -66,6 +66,9 @@ struct iosm_cdev *ipc_port_init(struct iosm_imem *ipc_imem,
 					       &ipc_wwan_ctrl_ops, NULL,
 					       ipc_port);
 
+	if (!IS_ERR(ipc_port->iosm_port))
+		wwan_port_set_ready(ipc_port->iosm_port);
+
 	return ipc_port;
 }
 
diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index 387ab1bb0c41..af294c9554cc 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -374,6 +374,8 @@ static int mhi_wwan_ctrl_probe(struct mhi_device *mhi_dev,
 
 	mhiwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/rpmsg_wwan_ctrl.c b/drivers/net/wwan/rpmsg_wwan_ctrl.c
index cadc02fd13a4..170baeb30759 100644
--- a/drivers/net/wwan/rpmsg_wwan_ctrl.c
+++ b/drivers/net/wwan/rpmsg_wwan_ctrl.c
@@ -134,6 +134,8 @@ static int rpmsg_wwan_ctrl_probe(struct rpmsg_device *rpdev)
 
 	rpwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/t7xx/t7xx_port_wwan.c b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
index d2529df7592a..73b894fdd537 100644
--- a/drivers/net/wwan/t7xx/t7xx_port_wwan.c
+++ b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
@@ -164,6 +164,8 @@ static void t7xx_port_wwan_create(struct t7xx_port *port)
 							&wwan_ops, &caps, port);
 		if (IS_ERR(port->wwan.wwan_port))
 			dev_err(port->dev, "Unable to create WWAN port %s", port_conf->name);
+		else
+			wwan_port_set_ready(port->wwan.wwan_port);
 	}
 }
 
diff --git a/drivers/net/wwan/wwan_core.c b/drivers/net/wwan/wwan_core.c
index 7097b58dafde..0efe4b122597 100644
--- a/drivers/net/wwan/wwan_core.c
+++ b/drivers/net/wwan/wwan_core.c
@@ -47,6 +47,7 @@ static struct dentry *wwan_debugfs_dir;
 /* WWAN port flags */
 #define WWAN_PORT_TX_OFF	0
 #define WWAN_PORT_EXCLUSIVE	1
+#define WWAN_PORT_READY		2
 
 /**
  * struct wwan_device - The structure that defines a WWAN device
@@ -476,6 +477,9 @@ static int wwan_port_register_wwan(struct wwan_port *port)
 	mutex_lock(&wwan_register_lock);
 
 	__wwan_port_dev_assign_name(port, namefmt);
+
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&port->dev, true);
 	err = device_add(&port->dev);
 
 	mutex_unlock(&wwan_register_lock);
@@ -587,6 +591,9 @@ static int wwan_port_register_gnss(struct wwan_port *port)
 
 	port->gnss = gdev;
 
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&gdev->dev, true);
+
 	err = gnss_register_device(gdev);
 	if (err) {
 		gnss_put_device(gdev);
@@ -683,6 +690,26 @@ struct wwan_port *wwan_create_port(struct device *parent,
 }
 EXPORT_SYMBOL_GPL(wwan_create_port);
 
+void wwan_port_set_ready(struct wwan_port *port)
+{
+	struct device *dev;
+
+	scoped_guard(mutex, &port->ops_lock) {
+		if (test_and_set_bit(WWAN_PORT_READY, &port->flags))
+			return;
+	}
+
+	if (port->type == WWAN_PORT_NMEA)
+		dev = &port->gnss->dev;
+	else
+		dev = &port->dev;
+
+	/* announce port device availability */
+	dev_set_uevent_suppress(dev, false);
+	kobject_uevent(&dev->kobj, KOBJ_ADD);
+}
+EXPORT_SYMBOL_GPL(wwan_port_set_ready);
+
 /* Raise DTR/RTS when an AT port is first opened, as a TTY does on open.
  * Unlike a TTY the termios baud rate is not used. Called with ops_lock held.
  */
@@ -785,6 +812,11 @@ static int wwan_port_op_start(struct wwan_port *port)
 		goto out_unlock;
 	}
 
+	if (!test_bit(WWAN_PORT_READY, &port->flags)) {
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
+
 	if (test_bit(WWAN_PORT_EXCLUSIVE, &port->flags) &&
 	    !capable(CAP_SYS_ADMIN)) {
 		ret = -EBUSY;
diff --git a/drivers/net/wwan/wwan_hwsim.c b/drivers/net/wwan/wwan_hwsim.c
index 34eea3edc824..92743964d8df 100644
--- a/drivers/net/wwan/wwan_hwsim.c
+++ b/drivers/net/wwan/wwan_hwsim.c
@@ -340,6 +340,8 @@ static struct wwan_hwsim_port *wwan_hwsim_port_new(struct wwan_hwsim_dev *dev,
 	debugfs_create_file("destroy", 0200, port->debugfs_topdir, port,
 			    &wwan_hwsim_debugfs_portdestroy_fops);
 
+	wwan_port_set_ready(port->wwan);
+
 	return port;
 
 err_free_port:
diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 1745d9f51a1c..0a0241c43a5f 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -946,6 +946,8 @@ static void wdm_wwan_init(struct wdm_device *desc)
 	}
 
 	desc->wwanp = port;
+
+	wwan_port_set_ready(port);
 }
 
 static void wdm_wwan_deinit(struct wdm_device *desc)
diff --git a/include/linux/wwan.h b/include/linux/wwan.h
index 23a8a8ee473d..02a5d00d034a 100644
--- a/include/linux/wwan.h
+++ b/include/linux/wwan.h
@@ -106,6 +106,9 @@ struct wwan_port_caps {
  * drvdata will be placed in the WWAN port device driver data and can be
  * retrieved with wwan_port_get_drvdata().
  *
+ * The port is not announced to user, and cannot be opened, until the caller
+ * marks it ready with wwan_port_set_ready().
+ *
  * This function must be balanced with a call to wwan_remove_port().
  *
  * Returns: a valid pointer to wwan_port on success or PTR_ERR on failure
@@ -116,6 +119,17 @@ struct wwan_port *wwan_create_port(struct device *parent,
 				   struct wwan_port_caps *caps,
 				   void *drvdata);
 
+/**
+ * wwan_port_set_ready - Allow user to use a WWAN port
+ * @port: WWAN port created with wwan_create_port()
+ *
+ * Announce the port to user and allow it to be opened. Before this call,
+ * opening the port fails with -EAGAIN. The port ops can be called as soon as
+ * this function is called, so the caller must be done setting up anything
+ * they use.
+ */
+void wwan_port_set_ready(struct wwan_port *port);
+
 /**
  * wwan_remove_port - Remove a WWAN port
  * @port: WWAN port to remove

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-wwan-port-ready-ec5b1390539c

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

