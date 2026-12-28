Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454564;
	b=jKuaHwukYFsGEfEPd8Kwxr5lxdrdLOOUCyLkiVcZhP2eesbBkXUv8SkcU2hZ0X/oR+TR
	 UadyiriQCK5b3aQK8EhWfjuVbXQyXmK4IH732vizk0R+pE6ak3mHohIliJC9E3gX+4K68
	 I5k/FbzmIYM3D/MjQyg1BvQFrNOYH5hRKUzbK4j9pwBCbfAoSO3+ihudZWU4BpLnT1qaR
	 eCDIJ5yp0MntGMxfxPOaHFVi9DvNnc9vtt4zmYsyx5KACC8Ib0WBluhACLc5Cq8cxth8y
	 6DoRlK6SeQ6bik7Xb49QDiVMXXXJqNGYguqrn4DYdysdj3e372c3yj1k9M0xApJFUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9uRx4OOALb8vOxITskJjZyBXtj2AEjP9c/0GwH5JFvw=;
	b=UiknMFxOgerU4Yob/9NlunKMgtJqNxCp4+FUgD+KS+lVHGbg9LPAZCasjRxOOhtsg81V
	 Bf+t3BqNMrJIMmrpeWm8B70AOEXqw91Rw1PisvSdcCfYo/3sptqG20TQc3aqgc+TE3I4V
	 x3gfgSGih7kGBFqisGpJwCWGas0uHpVIHpzXvH5w1JTDK9Z2kay7xXoIvbBFQ0AN3Jky9
	 0vu4fJsJ9Q3hAxOu9E2d0kS9UQ8hWsRlRzhKSMo3ZgdrCWAgpNP47SBQRtpQMWpRh3yV5
	 fnphf4DjnylpoIAlZjAs7GDP3IwVgWHJdu3fESjGt+mZFHyLk/7nPYREv9RxL12oVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohSVXaUL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9yaMGt5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E520606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E520606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohSVXaUL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9yaMGt5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pCkC1376384
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:42:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9uRx4OOALb8vOxITskJjZy
	BXtj2AEjP9c/0GwH5JFvw=; b=ohSVXaUL7PQ6eMP5cD/qJuHCbuEpe8X3o13fGo
	rprckNcvujUdvbw1XNh9V1DDRt2gejPpVP2MqBqTG5U9o9buv60Wi943aGuh8QZ4
	qzOpSYp8oEVi8rBL/8JN0ExhGFGt5Ro8DyWWdQXQH6BrZOufotbFeW02xQq8e+uO
	y2PtGpOmXcYbzfxnoMWgunWAS1uWEPBdIhLNI42hYmxNpM7TqUhff3OnY2vqdJVe
	c9137wXWi1aEy7Gl99AYNo3GS5j9eguG8VcS8bw33ABp2TrHXfAemXR+h09TxefX
	Cz+xALVxiN2NvhY4h2IY0rsMSpeoIPv+tdS6WL+5KxzcqnNg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfmtuq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:42:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953314b4437so1022930285a.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 02:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798454562; x=1799059362; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9uRx4OOALb8vOxITskJjZyBXtj2AEjP9c/0GwH5JFvw=;
        b=Q9yaMGt5uT8aQGiy8kG/KbZoOaj5W50+Sn9G50yAN2KxPtYKDXLiANdgQA8GYSSE0p
         eQQRsMtf6QkMTirYLh7mOUNCzsJmm+LLyEEL0w3rL5LvW5DbwgjX8qmybFfZaZI19LaM
         onbEBxkP9y3852TjoxXcf3QiDXOI8BOpiUIds91ekbYKMlrhrfLDAYShp9nP/b+YY1N/
         F+Dw2xGPMTwq34RqvXSIOzCkXF1GuJQqieEKrNMAwvuOGUCBvI33bRVXvzRIuYOT2PBP
         TU+1p1CGLoUruGqQgjySk2I8/uS7nFT8JS1nUZNPTCMFUwtxkWhZCa0Qb2H8tmwIfhbU
         aw4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454562; x=1799059362;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9uRx4OOALb8vOxITskJjZyBXtj2AEjP9c/0GwH5JFvw=;
        b=QhO3bIfwWSDubjycVU1/TjA6PSjiW+Ku3XT3Lq4mWvepX+jJ/GThVrNq77b2ZdP9UJ
         SMrxKo+6WyGU++ATiup83Lxuq4bLsCtlYsj03PgO642f6vnszdDTx3Z9yENtulpANsQw
         Fpv2hD4IvRv+d7NgxYwCHze3Gmwf9I/IWT9Ze+5Ufw+t4gisV+i4WR3XN1KvhxQm1Qe3
         sMjBVX+9HyvboYqfA+3EULHcqA+PVq0RgitRh5voGdQ5yXMkveVCKMs9muaDMMvbizry
         dEgWbZVB0T0D0eBYhweYhaoUc/c+y0Ik84yO4hF9zcgjK/aSNjcv2YZVU28qED084NIE
         hvDQ==
X-Gm-Message-State: AB4q+uFFNLDCrXLOc12D1eGCwAzB21rw11zo7HsaQREwUWzIrpddKDxf
	3ryfNUc2Ax2Vb8AjTl0dC46HHcYxwM1zseCG3nn2qBRB82Lb/HbYx1zEjwa3psX1b/9ZvGbaGYu
	SIM1/9pbBOGx5rV2rY2HJQ2HztK7yIry+TMPUv3ZDkee/9Er+3PnG4fk0HWpkXtQ=
X-Gm-Gg: AZFdTZehnFkuByMtMUDuzPLBggJjEOdSD0Z9nxV0r9D4b0TJHB5DSJ+PZVSTgElGb9R
	uMW9gbjbPknz5TnptzgdMkNJHb5xCQGerHCEmvXHxL6Uk19kT0tEcDf6fZjFaWCTnFRugcdPvAk
	vntUULeiJoZJuoU6q8c0p/1sVWpjGRTD3Frux59SgtTaWpCco6i9fsQqp7p5vX1pHBGOCRxSaZU
	1d2k63p5y6JMSgxsZyhnic/Ueb4aOV8fJBMdjoPXlc3CLvJ2nUqxqIYiwEPatHUPQfUuBTCvnRJ
	Cq4Bs2VXjBGZV6Fv6wosKa5jPF9Oc4LeEvfkm20J17TqVJ4GUcp0B9HS6W8ZHp9SJ5pCN9Q0rhj
	hU/iVhVrHk89PRAK4mE/SOpXeY7aoKm5g4SgDny5bX3FG1ytdrCAl0Nfyg7cH2MKSaCF93epZxc
	hgk4U2GkDOjneI+8R+ffi7Gbn/QkngoUTKSB3VLvHTTanJloKr9zXM1qxCZf+h6NfFfEFhiXYY
X-Received: by 2002:a05:620a:4453:b0:94e:31fc:28d9 with SMTP id af79cd13be357-9562c002a3cmr3381976385a.53.1798454561714;
        Mon, 28 Dec 2026 02:42:41 -0800 (PST)
X-Received: by 2002:a05:620a:4453:b0:94e:31fc:28d9 with SMTP id af79cd13be357-9562c002a3cmr3381973985a.53.1798454561216;
        Mon, 28 Dec 2026 02:42:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5c67080e2sm3096603e87.1.2026.12.28.02.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:42:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 12:38:13 +0200
Subject: [PATCH] usb: typec: ucsi: fix use-after-free when registering
 again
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
Message-Id: <20261228-ucsi-unregister-uaf-v1-1-42e75ef806e2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABQ8MmsC/yXMQQrCMBBG4auUWTtgRlDxKuIiTf/UcRFlpilC6
 d2b6vJbvLeQwxROt24hw6yu79IQDh2lZywjWIdmkqOcg8iVa3LlWgyj+gTjGjPLKYbLkJFjL9T
 KjyHr93e9P/722r+Qpn1F67oBKHvI33cAAAA=
X-Change-ID: 20261228-ucsi-unregister-uaf-23a17dfefab2
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1889;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=n6sBkf8FQfoBqG4YyBhkHna+LTuaRCuBEQVVgMT3BGA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMj0c/OMQKpOr4ixU71KelePUGU4sI6JUZY7jZ
 qYbgTiiLrCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazI9HAAKCRCLPIo+Aiko
 1SzEB/9hY/IAxJ95d6IaI//VW4Cns1zot/V+wD1haeY2aecjmALNh3ocEotCAdX48C3v0r8LXdQ
 XAnRNNl9+63b50Yg5lMhtk2g2gz+i96prdqhiERXzJOTZk53cTRaKH7/ozp2O7WTbcqUvNGX0GK
 B1HLjKWGKbMTslkAoxQfZlo6zAApzxkDCNiM5BqFYWzd75xqQuRv7fjEGbbAE3n+wWIalcwLqgZ
 4ISeCCWu4kv+syY4rolDpK3qYl8YY9VzwWVQCBcrNM/Kjrzi4sAhd0jzbsQvLGBu6HY1pF/ZLad
 y4RFcbiVUrbIPWloXTibTKtTeHYilesYgOGe30R4sckpiVH6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX0gTWthO5Zv6M
 AHXRHMidAdcwenvemBw8uGnQPXZir6dnukk0lgpxx0SmLbhG2CCTA0HX832bktLM+CZ/U0JYU12
 GQWFnxxhL1gcAY+3pedBFrJ1JofMhNXHOrW2/mjUbJ3QODkRL8NVMo44rrEDhcIdPzFjgcaFocf
 IXX1V6BvKDskthr1BCQz5oasa4HIu9PMojXe/AxsPMYzmyQD+tqypYqiABHZFHTh/dDEkbvRYxN
 uXzaKwElu4aWcxvJftXpfzud4HBH7G4h4K2FQ//VT0xCV+Mso5jzn+jPjLUkFWK4p/p2jNQPeIn
 LONEZHGQd4CftEt3K1kr6wDPfWK0+/qOMk9myPyDW2+9GuQCg12kVMkv6RvyExAjtQp3PkAQN4V
 epELU/E1MuXpRYnso8gQRrTXr4Y1iNK0v4L2qwVmMg0zpgCiuk+yrpEUHQi2N/5r1irWM/sqheQ
 lKszVjj4tSMGhoa0u9w==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b323d22 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=F0MPXdpvmRGWSiH366kA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: R8Lkof1v8gXfCkNrqtZtoz-j-WLI3P76
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX6QK/FejzN+y+
 MnHz1Q2gH+hX4Tzba7nTHcn0za8BD/8jE5/cBy7/wVRw/pFBW3n9fBN8IZ1Ld0Q+4ab+C/g/hkk
 qpZeQ9KzGP8CUtxv0FgXMgT2GlJU/ro=
X-Proofpoint-ORIG-GUID: R8Lkof1v8gXfCkNrqtZtoz-j-WLI3P76
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280041

ucsi_unregister() frees the connectors, but leaves ucsi->connector and
ucsi->ntfy set. That's harmless if the instance is destroyed next, but
ucsi_glink and ucsi_ccg register the same instance again, the former
each time the ADSP restarts.

Until ucsi_init() has set up the new connectors, a connector change
queues the work of a freed one, and ucsi_unregister() cancels the works
and unregisters the ports of the freed ones. The latter happens on the
Qualcomm RB3 Gen 2 if the ADSP stops again before ucsi_init() is done:

  ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: error -EIO: PPM init failed
  Unable to handle kernel paging request at virtual address 00636f7270657400
  Workqueue: events pmic_glink_ucsi_register [ucsi_glink]
  Call trace:
   try_to_grab_pending
   __cancel_work
   cancel_work_sync
   ucsi_unregister
   pmic_glink_ucsi_register

Clear both when unregistering.

Fixes: bdc62f2bae8f ("usb: typec: ucsi: Simplified registration and I/O API")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..7f69bc3dee89 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2476,6 +2476,7 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	/* Disable notifications */
 	ucsi->ops->async_control(ucsi, cmd);
+	ucsi->ntfy = 0;
 
 	if (!ucsi->connector)
 		return;
@@ -2487,6 +2488,7 @@ void ucsi_unregister(struct ucsi *ucsi)
 	}
 
 	kfree(ucsi->connector);
+	ucsi->connector = NULL;
 }
 EXPORT_SYMBOL_GPL(ucsi_unregister);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-ucsi-unregister-uaf-23a17dfefab2

Best regards,
--  
With best wishes
Dmitry

