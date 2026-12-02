Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237008;
	b=kl6XBKsbDFy7L6ydCi1eyf7rr68jDnRS/3I2stLHHEgZfaBBfNeezxZxIpFtEbr6hnN2
	 S2SN3YMunAq2sxGIH3K4Et3JFg08uzv/8mWzXXbw8qUUKjuDenkfUgixR6HGEpIvZvUH/
	 naJQw0zh9oabnl/C1ALMAdHSP0O+Qz1TGEDTANwqP4O6QLSvXDncaoUPKQ5zk0daLQD5e
	 xH9gB5nCSlOCWI3uekpg0B85QciGDw127K7YMyFpk7EQCuFQkax002mCrcqmZaAOUgrKT
	 HtQDnVqQ4kBBCiUFBhk5uG4sLsFHfCvpp+oARrWgpFntJKqwTFLakQv719yqalFmLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L/vafoE0DEwQKcgzCzCrLGSh/C8Up/97VARzyvJjjiw=;
	b=zZXTH/xFbk0kKCl+eMk2B3XIPIB2dKFZGtq8bIexS+Yh/NIGfNE3yQAktnhdTsShSiMv
	 XF70nVwiPScy1wg5mItXloBacrgohWmlPOn+mRQiq8STqhWTC6On/Q8qudKmn/npu83b6
	 U5hp37pCmp50iEnGJfXRXAsf/HzPyQfXfY3sPK+Pyt0InU9bIkRhIQxIWYbcxiP5D+AJY
	 l2Mx7ByP0tq0HPSpQJssds3rIcDAfrWnu4Iaduc/daacRwvFwWWQpoXMzMzcyCDTE6v7v
	 2uTaWkc0XRCpTzLl/FSIKVfrGFOJQPwWikpCS3PF7UqlXw+xfb9uaLTWn7ff668+FDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnaE6nVu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IyWX6y4P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998A5606A698
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 18:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998A5606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnaE6nVu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IyWX6y4P
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I6ESx2207414
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 18:43:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=L/vafoE0DEwQKcgzCzCrLG
	Sh/C8Up/97VARzyvJjjiw=; b=TnaE6nVun67PxkcIat1sTvdISpf2oxk+SnZO6k
	XQh+0np0K+v5f2oXLWaOJVVb+quWGIB5IalboXtSLfIDKfOQnJVZILugLKL7Zn+A
	HFPXC21o0gs5ncY7RuJf8XQZt0OQs0jyX1AhqATbCHTxntth7KofDfic21DQk0Jd
	Ybx12dyzMrwl2jEx4922BTV7XJPnZvWAUy2ve5w9cjOgGOjI56UFx23cZ18F4S7T
	qsM3vrsWxFHyBgZ7Hvkh8FSLWwWNCXYvuG8vM0O6tb8Nd6jnsGXdsg+c8UDrrLJ3
	uTjqoI2lNQxlQupD0jBycCPLJMpX9REEeHFBXx+QLmbjSJoA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr70ug8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 18:43:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so14680211eec.1
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 10:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796236997; x=1796841797; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L/vafoE0DEwQKcgzCzCrLGSh/C8Up/97VARzyvJjjiw=;
        b=IyWX6y4PFrUWnFAclUlmKW9WPU87V0Tm3jMXBz5SdljNh/Rl2LoHSYu+TBP6aLNNIc
         TUwjAR86qnrY9tZsGQWgE+9s6bEruVOgreOgwNuI0EwUHw38EAJ+/YvzQOBeN7Ay6W4o
         bkSyqvy5fUhw0ACx9zeFOihZvRQIcVBjD45GJVCpIL8dvr1p2Cg/2PacbSrPZAT3eP0r
         hjlz8xXKdp8tD//5m/egmiFsy/pFsXMThdJIcyn7O9KMzTtR+fQS6u3C3wEjQ7SWvJhb
         4SyvCroREB+txODOijkZtCDUbPGSYVZKT8o+UwPToT/cgFn9szAk4E1Xvkm5D9lRv6cK
         NelA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236997; x=1796841797;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L/vafoE0DEwQKcgzCzCrLGSh/C8Up/97VARzyvJjjiw=;
        b=jxctbsGbx50FQmr8FX+MLosAL41sBj0CtZdD3mHv31JeDD2HTtl9X7DTSqaLd9qzau
         I09jqG95uBRboHWE9KodNaQ77zevBFQQw5gI8Azunh/DRdgmcNBnLhEWk5UvR/rTUdc0
         h+XH5oRQ/8RmivTeoIPd7954Aue2GofdQMOiNtPZ6HdLnV+vRB0bhzip3LlvpajblUKK
         QDuK5z4Zzz6eZbIDACMVcld6YhlM3NIyPuka1DRO8C6QQt2/i8zgQbYLP5tIfRfdx6tH
         lTKL5fZ5pca63RTRqMhfN8BkbKWVUK5b9yR9COfaVdZsz3zC0Nl69xh/bIlQ48umFRaY
         cvew==
X-Gm-Message-State: APuU4Z+KTvVsSySobnYYc38JPcueu8cOVJJchjdzomJWtcw09EvrbITr
	VZUo2JFUqkycz9LKWczMZKAFwp1idiIYzqhzo520nt7nggWb6gJDddmxAq2QQFnQIuBaQo02gM/
	ozjqRe5kTxvJ458oQ4uN8hFLYPfEiWfR+lTOx97DOpODhOCmfdFVrC9TAq92sIlA=
X-Gm-Gg: AZFdTZdKLEK1HiSaVLSGXB0qFNygInhSUn5M9PfvpNl1ukhX3o005eM1b5PiIjiJGiW
	WtxpeFS5xRK0LBb8NHvFl9sd6LJdInO5HHnmZ/294Etrn0E7gM5LnOPQqqHuQ0kKibo0Dab17ky
	Pje7+Fs4pnuCvikggf2oknDA1LBYDZKpDj7J3UU0KF0R8/4N5hXRw94tqaBme9KzhBhM+8wuIyz
	9if/EQ2Qv6eyFQMPHq2Mdr5+gEQIk3MnL1Eh9BVw8oR/iO2NKO40OAYbKU/ONLjQh+1gG9fyO4h
	VFeRc0QnLbK5pdjQXrmxdE+sbd0MkpuV9CgnTs636ekSf8PksibFdsOx0dTPMiGWFJ6ow8WYMnD
	orSCeR4aGtFn0oipYQ1hNl4BdFw+ZgBNkI7E3nwTIuRkxPMMKP9Cka2sywZtQjGhN7Asp2ViJqd
	z09rFoYr45bZ5PMJZoJ6WXqJgNAR9xP7aOY8J6OSparg==
X-Received: by 2002:a05:7301:6486:b0:378:1191:43ca with SMTP id 5a478bee46e88-3863f1355b2mr34321052eec.18.1796236997100;
        Wed, 02 Dec 2026 10:43:17 -0800 (PST)
X-Received: by 2002:a05:7301:6486:b0:378:1191:43ca with SMTP id 5a478bee46e88-3863f1355b2mr34321019eec.18.1796236996226;
        Wed, 02 Dec 2026 10:43:16 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm133058619eec.26.2026.12.02.10.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:43:15 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 00:13:10 +0530
Subject: [PATCH] usb: typec: ucsi: Do not override an active alternate mode
 with USB mode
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
Message-Id: <20261203-sm8750-dp-issue-v1-1-a519848958ad@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAL1mEGsC/yXMSwqAMAxF0a1Ixga0YP1sRRxYGzWCHxorgrh3q
 04enMG7Fwg5JoEqusDRwcLrEpDGEXRjuwyEbINBJUqnYVDmIs8StBuyiCcsVK+N0mRKYyG8Nkc
 9n1+xbn6LNxN1+5uB+34AEeHreXMAAAA=
X-Change-ID: 20261202-sm8750-dp-issue-82f6b26eb9bd
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Praveen Kumar Thuppa <pthuppa@qti.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796236993; l=10332;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=CgaEegjhHIN/Yb9Y73Pzt4DeNt0UtfWZI5xeKpQxpek=;
 b=oUL4xc9YpEbbKMZ2YKS5eT1hFKNWdvJ+OFQuuUlM74mzx9l7bUL+/8Vc0sa4kfhMpA8WUhXZm
 Ep370qnyN10DZo9j2vcvqrLDyXxKzPQ4Zhzsz7oYc2MqPGPWnHpmH66
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX+DTxB0qd1EZX
 7hMAH1ytbsIg3W4PBIkKDai8WQTJ0J3shzinqoBpljttPsVeE3bjCVTABWdQe2h3yv9EHyHgBUD
 PXyXRS5ZD1nU7n/bbuYRg/JOGV2WqKU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX1Y/GS7ZYVZpe
 ukEG+C0FASzDk9UzQPB8QV4RY4Q45b6gFQLwhyONmvyLWiKSLbzSLu3XHk6FDYflLJH0xCJlqz4
 wwnr4GN+0+It6WSTwzRcNlqQARtHir7GnFkmx+6b3wMLolLcVJJ2oFwvxyu6KBXLZOGS9T8LOqO
 dO+wQ5/ch7V3z6aHqEzBeNP0H1ABGQ8rCNZQJ1hyNAZv7FqYWgW3JxGo7hRXSywUAcXt2V0rJDA
 GpYIJzMmJPsRLPVt4wGLYgFUzr1jQOiM1VNruTRHmbEP95C4Ajea80bTzPy1gB0YJxsHS/0S0X2
 vjT5cufUhSdKae7oQJ29AQvyjJ3NX/zEkb2ibj3u6Yr9N24hRsspsfSnBQamoQffUq8zguN9Cfw
 WVaR7HtLhcTXhIb+NUrkdSq4BMAkaXlMXWQ8ej1F+qMKB/apBy5TBgb852jhB+B3J/eJrnuUKDr
 qiL+DBY6e6f5tbwz0UQ==
X-Proofpoint-ORIG-GUID: nniQKj5snpQwINUIaWkXIxQK4MRQg0i6
X-Proofpoint-GUID: nniQKj5snpQwINUIaWkXIxQK4MRQg0i6
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1066c6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=ZNnp0QlrKu42Twl0:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ChhD0htyvZqeTtQtlHEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

From: Praveen Kumar Thuppa <pthuppa@qti.qualcomm.com>

ucsi_partner_change() switches the port to USB mode whenever the
connector status reports a USB partner. An alternate mode can be entered
through a path other than the UCSI alternate mode negotiation, for example
pmic glink altmodedriver that programs muxes from firmware events. UCSI
does not know about such an alternate mode, so a partner change handled
after it is up takes the muxes back to USB.

On SM8750, when the Qualcomm PMIC GLINK altmode driver enters DisplayPort,
the USB mode update from ucsi switches the wcd939x-usbss mux, which carries
the DisplayPort AUX lines, away from DisplayPort shortly after the hotplug
handling has read the sink capabilities and EDID successfully. The next AUX
read times out with -110 and link training never runs.

The check cannot be done in UCSI or in the driver that entered the altmode,
as neither knows what the other did. It is done in the mux layer, where the
state is applied. Record in struct typec_mux_dev whether the last state
accepted by the set callback was an alternate mode, and add
mux_set_unless_altmode and set_mode_unless_altmode, which behave like
typec_mux_set and typec_set_mode but leave mux devices that are in an alt
mode untouched and report success for them. Use the latter for the USB
mode update in ucsi_partner_change(). This also applies to alt modes that
UCSI entered itself: a later USB mode update from a partner change no
longer takes them back to USB. Any other accepted state clears the record.

Hold a per mux device mutex around the set() callback and the update of the
record, so that the check cannot interleave with an alternate mode entry
coming from another path. Give every mutex its own lockdep class, muxes
such as wcd939x-usbss forward a state to a downstream mux from their set
callback and must be able to nest.

Ports without an active alternate mode get the same states and error
handling as before; the set() calls are now serialized per mux
device.

Signed-off-by: Praveen Kumar Thuppa <pthuppa@qti.qualcomm.com>
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/typec/class.c     | 22 ++++++++++++
 drivers/usb/typec/mux.c       | 78 +++++++++++++++++++++++++++++++++++++++----
 drivers/usb/typec/mux.h       |  5 +++
 drivers/usb/typec/ucsi/ucsi.c |  3 +-
 include/linux/usb/typec.h     |  1 +
 include/linux/usb/typec_mux.h |  8 +++++
 6 files changed, 109 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index 34ced6d1c224..38c16518f674 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2506,6 +2506,28 @@ int typec_set_mode(struct typec_port *port, int mode)
 }
 EXPORT_SYMBOL_GPL(typec_set_mode);
 
+/**
+ * typec_set_mode_unless_altmode - Set mode of operation, keeping alternate modes
+ * @port: USB Type-C connector
+ * @mode: Accessory Mode, USB Operation or Safe State
+ *
+ * Like typec_set_mode(), but muxes that are currently in an alternate mode are
+ * left untouched, no matter which driver entered that alternate mode. For
+ * generic mode updates that must not override an alternate mode.
+ *
+ * Context: May sleep.
+ * Return: 0 on success, or a negative error code from the multiplexer.
+ */
+int typec_set_mode_unless_altmode(struct typec_port *port, int mode)
+{
+	struct typec_mux_state state = { };
+
+	state.mode = mode;
+
+	return typec_mux_set_unless_altmode(port->mux, &state);
+}
+EXPORT_SYMBOL_GPL(typec_set_mode_unless_altmode);
+
 /* --------------------------------------- */
 
 /**
diff --git a/drivers/usb/typec/mux.c b/drivers/usb/typec/mux.c
index 57149f537692..f520bd2861ee 100644
--- a/drivers/usb/typec/mux.c
+++ b/drivers/usb/typec/mux.c
@@ -13,6 +13,7 @@
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/slab.h>
+#include <linux/usb/typec_altmode.h>
 
 #include "class.h"
 #include "mux.h"
@@ -390,9 +391,42 @@ void typec_mux_put(struct typec_mux *mux)
 }
 EXPORT_SYMBOL_GPL(typec_mux_put);
 
-int typec_mux_set(struct typec_mux *mux, struct typec_mux_state *state)
+static int typec_mux_dev_set(struct typec_mux_dev *mux_dev,
+			     struct typec_mux_state *state, bool keep_altmode)
+{
+	bool altmode;
+	int ret;
+
+	guard(mutex)(&mux_dev->lock);
+
+	if (keep_altmode && mux_dev->altmode_active) {
+		dev_dbg(&mux_dev->dev, "alternate mode active, ignoring mode %lu\n",
+			state->mode);
+		return 0;
+	}
+
+	ret = mux_dev->set(mux_dev, state);
+	/* A state the mux does not support leaves the mux and the record as is */
+	if (ret == -EOPNOTSUPP)
+		return 0;
+
+	/*
+	 * After a failed set() the state of the mux is unknown: drop the record
+	 * instead of keeping later generic mode updates out indefinitely.
+	 */
+	altmode = !ret && state->alt && state->mode >= TYPEC_STATE_MODAL;
+	if (altmode != mux_dev->altmode_active) {
+		dev_dbg(&mux_dev->dev, "alternate mode %s\n",
+			altmode ? "entered" : "left");
+		mux_dev->altmode_active = altmode;
+	}
+
+	return ret;
+}
+
+static int typec_mux_set_devs(struct typec_mux *mux,
+			      struct typec_mux_state *state, bool keep_altmode)
 {
-	struct typec_mux_dev *mux_dev;
 	unsigned int i;
 	int ret;
 
@@ -400,20 +434,48 @@ int typec_mux_set(struct typec_mux *mux, struct typec_mux_state *state)
 		return 0;
 
 	for (i = 0; i < mux->num_mux_devs; i++) {
-		mux_dev = mux->mux_devs[i];
-
-		ret = mux_dev->set(mux_dev, state);
-		if (ret && ret != -EOPNOTSUPP)
+		ret = typec_mux_dev_set(mux->mux_devs[i], state, keep_altmode);
+		if (ret)
 			return ret;
 	}
 
 	return 0;
 }
+
+int typec_mux_set(struct typec_mux *mux, struct typec_mux_state *state)
+{
+	return typec_mux_set_devs(mux, state, false);
+}
 EXPORT_SYMBOL_GPL(typec_mux_set);
 
+/**
+ * typec_mux_set_unless_altmode - Set a multiplexer state, keeping alternate modes
+ * @mux: USB Type-C Connector Multiplexer/DeMultiplexer
+ * @state: Multiplexer state
+ *
+ * Like typec_mux_set(), but a multiplexer device that is currently in an
+ * alternate mode is left untouched and counts as success. The check and the
+ * update are done under the device's lock, so a concurrent alternate mode
+ * entry is never overridden, whichever driver performs it.
+ *
+ * Context: May sleep. Takes the multiplexer device lock and calls the set()
+ * callback of the multiplexer.
+ * Return: 0 on success, or a negative error code from the multiplexer.
+ */
+int typec_mux_set_unless_altmode(struct typec_mux *mux,
+				 struct typec_mux_state *state)
+{
+	return typec_mux_set_devs(mux, state, true);
+}
+EXPORT_SYMBOL_GPL(typec_mux_set_unless_altmode);
+
 static void typec_mux_release(struct device *dev)
 {
-	kfree(to_typec_mux_dev(dev));
+	struct typec_mux_dev *mux_dev = to_typec_mux_dev(dev);
+
+	mutex_destroy(&mux_dev->lock);
+	lockdep_unregister_key(&mux_dev->lock_key);
+	kfree(mux_dev);
 }
 
 const struct device_type typec_mux_dev_type = {
@@ -445,6 +507,8 @@ typec_mux_register(struct device *parent, const struct typec_mux_desc *desc)
 		return ERR_PTR(-ENOMEM);
 
 	mux_dev->set = desc->set;
+	lockdep_register_key(&mux_dev->lock_key);
+	__mutex_init(&mux_dev->lock, "typec_mux_dev->lock", &mux_dev->lock_key);
 
 	device_initialize(&mux_dev->dev);
 	mux_dev->dev.parent = parent;
diff --git a/drivers/usb/typec/mux.h b/drivers/usb/typec/mux.h
index 58f0f28b6dc8..ed9b2435d381 100644
--- a/drivers/usb/typec/mux.h
+++ b/drivers/usb/typec/mux.h
@@ -3,6 +3,8 @@
 #ifndef __USB_TYPEC_MUX__
 #define __USB_TYPEC_MUX__
 
+#include <linux/lockdep.h>
+#include <linux/mutex.h>
 #include <linux/usb/typec_mux.h>
 
 struct typec_switch_dev {
@@ -13,6 +15,9 @@ struct typec_switch_dev {
 struct typec_mux_dev {
 	struct device dev;
 	typec_mux_set_fn_t set;
+	struct mutex lock;
+	struct lock_class_key lock_key;
+	bool altmode_active;
 };
 
 #define to_typec_switch_dev(_dev_) container_of(_dev_, struct typec_switch_dev, dev)
diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..8709c69d1452 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1357,7 +1357,8 @@ static void ucsi_partner_change(struct ucsi_connector *con)
 			break;
 		default:
 			if (UCSI_CONSTAT(con, PARTNER_FLAG_USB))
-				typec_set_mode(con->port, TYPEC_STATE_USB);
+				typec_set_mode_unless_altmode(con->port,
+							      TYPEC_STATE_USB);
 		}
 
 		if (((con->ucsi->version >= UCSI_VERSION_3_0 &&
diff --git a/include/linux/usb/typec.h b/include/linux/usb/typec.h
index 10a783b738ef..02a7a325f868 100644
--- a/include/linux/usb/typec.h
+++ b/include/linux/usb/typec.h
@@ -353,6 +353,7 @@ int typec_set_orientation(struct typec_port *port,
 			  enum typec_orientation orientation);
 enum typec_orientation typec_get_orientation(struct typec_port *port);
 int typec_set_mode(struct typec_port *port, int mode);
+int typec_set_mode_unless_altmode(struct typec_port *port, int mode);
 
 void *typec_get_drvdata(struct typec_port *port);
 
diff --git a/include/linux/usb/typec_mux.h b/include/linux/usb/typec_mux.h
index aa9ebb7e2fe0..05b066c0f888 100644
--- a/include/linux/usb/typec_mux.h
+++ b/include/linux/usb/typec_mux.h
@@ -99,6 +99,8 @@ struct typec_mux_desc {
 struct typec_mux *fwnode_typec_mux_get(struct fwnode_handle *fwnode);
 void typec_mux_put(struct typec_mux *mux);
 int typec_mux_set(struct typec_mux *mux, struct typec_mux_state *state);
+int typec_mux_set_unless_altmode(struct typec_mux *mux,
+				 struct typec_mux_state *state);
 
 struct typec_mux_dev *
 typec_mux_register(struct device *parent, const struct typec_mux_desc *desc);
@@ -121,6 +123,12 @@ static inline int typec_mux_set(struct typec_mux *mux, struct typec_mux_state *s
 	return 0;
 }
 
+static inline int typec_mux_set_unless_altmode(struct typec_mux *mux,
+					       struct typec_mux_state *state)
+{
+	return 0;
+}
+
 static inline struct typec_mux_dev *
 typec_mux_register(struct device *parent, const struct typec_mux_desc *desc)
 {

---
base-commit: 9357829ac604c28510b71b154cb6630af81226ff
change-id: 20261202-sm8750-dp-issue-82f6b26eb9bd

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

