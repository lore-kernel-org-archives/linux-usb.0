Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454747;
	b=rmU5dt+2qnR6NGk8faxKjCT90Oh0v+YYI1cHPwxcXfs45H6hDiGIY6gGoeMMyQtND/Q+
	 xo3S6HNboWyklCk3VFc4WG5i2+FQJECfgoJekByNzGGK56ZT0JomMWEcio8lVVCNH6b3k
	 03MTijHJYlDDwjW1ZBD1wlxuuaW6/jeEx7lUEwU1MJF84v4JkFNf4LfUBeWRiotSBz4Y9
	 oyS9D1GBzuqBRPpUDOtNf+Z/4hfbiPQ6dOswe4H31agHOvHRAAoD/3iS1urxTApv+2YZc
	 Pnbd530GvphfLe5U9EcgVqWgF/amFGi414zKy9Rh+dhddOpKCxE+Rl82uCZ+NImtW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yRB3BMZqNm2zNKrrGHWF3gBSMsYSiNEcYlzzTkRBcrw=;
	b=wt1b0wf9843Z/5EJhTkMl9jKdsVTgy0tY9FYwlK8I/WbSbylJ7cTNlz0CYgnE7UjhMJ9
	 4rxFyP24lMs2fzj9lKHp+3+JVdioyCsf75pYg70GF0eSPyKN6YeTtq7Gr8JE7bUsQWDcJ
	 fOBOZMVX+AjLR9nefYHIjU0NNsfeKsdEn3uwtqkplFZp1w7kTKfIyfFcmcjp79H/+xcBf
	 pME/AC5gvFFx86/PbIOT2qrpBZ/MmY1BmL9vfdx91ufDsOLviT2+7gibrPpz2lqYdHwSH
	 vlsxJQysq2XI5S9sW44qWkLcm/mI+KKoW2MuGSSP7CRBDZpQzNv8nSQXKprNHjogt6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+9CvbSC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxxqVtd8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F82606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+9CvbSC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxxqVtd8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p6Sn3242398
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=yRB3BMZqNm2zNKrrGHWF3gBSMsYSiNEcYlz
	zTkRBcrw=; b=d+9CvbSCByJhyfQPPHiKDWlXuxMMZdETUXgXWx8mBc0A1G1FVEe
	Hk1YLuwk2vUjLkHMkwS1kDexilyTvK6F8nCevD8V0HV7X0Yaaev2Ao//jVb4rcl2
	On0/fUs92BfNnIxY1jIbZ7nORPb4pi030/hgDR29/zIxTVWRIIcQDmuXN7JNhi2a
	R+w2Sm5pFqXOqmBeu+qWD4uxBZsEoLuRiOc8OZddVGS3xrZ+pf6/PDhB+qA7oKlg
	TNP0hSU+xYHATcELvMuxC6dAajpoIhZKfrkjNokI14mAl2sehWJh3USHN2waUmU+
	IXRhivmC0OijBzLrb6P5K3HMsIWRxsLEUQg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrn0wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:45:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f712ccdbd2so41556325ad.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 02:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798454745; x=1799059545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRB3BMZqNm2zNKrrGHWF3gBSMsYSiNEcYlzzTkRBcrw=;
        b=fxxqVtd8EhCOxQhU98ITa1jExxTpsLNXo8lBJQhwSQR1Ig9nPXEqYNspMOpp0pVApL
         FLsmVMZbmTW24idqwWKkzb0nibe6FlTwiBsJXyVQy+FH4WEoqLCvImpBVuCD8b/ebOnn
         IqUb+Niy9F0YXVtbaE96wF3w0oT3nx7xbTrLhu31VsyX6s7VFrKp0oOZgsoU8DrG/h+F
         5K+ooxWfLut5wxPyuN2G0VC+54BvSP0Rk+TEY1rhmi3uE8J/kilXFJuHr/RQCJ0zivwI
         Ra+vdeCs4GMbmLJGsqVayjv1i4tnTmAFC0HcRzZ66VwvqLFK/3dLEnfLbKOKa3xSafDT
         h9zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454745; x=1799059545;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRB3BMZqNm2zNKrrGHWF3gBSMsYSiNEcYlzzTkRBcrw=;
        b=SeGoiyxzFX0hnV7ezBWytjjjKec95Q0Wlj1qgJ2APbhlR/FzOZUbZZBw3c9e/kljG8
         5gvNYNsMDs6lo9c8u+qVGKJSKX1SByk53X8jrME5B5vabI3k/dGf5FGd70pEl7Wff6Jb
         3VSGsagnm5hSu32Dgf4hf2z9L5nJd3C1sHMxDiqxSArOwicXt0j+vRBrGZjU0t0M3NOq
         cb9xcjBx5uRabkeNQ6J2DEnP1VoRznmqkZUDjKH67IXzi0jOPFjcUJ67iFD2+pPvUjqL
         axoeHLADHyBD64+/XJ7dNZ7fkooc117gXLl+z+xVvhCa1zLioKsC9oOItv4tLp99JBmN
         SRGg==
X-Gm-Message-State: AB4q+uFn4jtOlK9vyUkSTf90Oo0YvgUq3jd0D+D8ZBlW1FYOHTlZOieN
	YvKn4GTBmrVEwl7mgamwwTCDTHjrdlnfmOWSJGS5yZdijjKvIq9pk40cpqnVItZxPP76RsmJdMt
	cDhQD9tL5KnWhsV4hj+u7EWyRCJT2Z/6gUq6YpOgk0bqwSFNGU0SpExdwJ80i6wI=
X-Gm-Gg: AZFdTZdRlVNEGCoHEfRvrgW6qxaiVc7S40ibz8vNbHKBjP2F/6rLO9Iqw7ccEL1iQWn
	/Zgku9i2b/SsuxuTQLU3XVaHRTXhuthijoHl+Skn2/TXPIzVtjdsgATqBdk5289ZRDGbEfPNp66
	kXqeyNBSDoXRzje691zhbECXkM/vD237ql3WWOHFhD6Qf3W+I21L2H2eV111+stEWlc7nxPyQXV
	ArdsFkBUZOVnmlnkZJrwLRi2Lxbe+IRsR/QGxyIgQcCVPWOg3D7AW9CuTE67AktbM1BNqOjQ1Gg
	2a8obmJUS6DzI8OYBDc1BXxFPl/12BEen4uL7ZNW0CB5QpM9u00SiE2n1pCc9pTPcHqF3OqLR9+
	NA6b5KQCA4Ly8J4fDZOsQMk8vVV44yuMNh/7Y50KvKMl0OS+hYVLJxg6idyadLkVk7DQDL0DvA1
	5JMu6lRSuKX01Z3QmR
X-Received: by 2002:a17:902:fc46:b0:2f7:66ef:ed6b with SMTP id d9443c01a7336-2f7722e754amr153102095ad.9.1798454745359;
        Mon, 28 Dec 2026 02:45:45 -0800 (PST)
X-Received: by 2002:a17:902:fc46:b0:2f7:66ef:ed6b with SMTP id d9443c01a7336-2f7722e754amr153101905ad.9.1798454744834;
        Mon, 28 Dec 2026 02:45:44 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7e3ea3a54sm55245695ad.66.2026.12.28.02.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:45:44 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Subject: [PATCH] usb: dwc3: Program eUSB2 UTMI opmode in host mode
Date: Mon, 28 Dec 2026 16:15:40 +0530
Message-Id: <20261228104540.2483332-1-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b323dda cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=NvqZ42uWA-zxnnWS4bkA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: kExR1DI8OrHzP4Hr6yU6C3SO4rBf036R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfXyKEWd7NOmIWq
 XoixxsPNYqLwl2/K6DM/CeLnWT9e6PD0TPXkTJI8vLQZ2bGtpDJ/iiOlxHy3Nr2rIVvsLYYvopo
 CdFJ/CeiqRwOkF8vMsvjdAVr4rEF7gc=
X-Proofpoint-ORIG-GUID: kExR1DI8OrHzP4Hr6yU6C3SO4rBf036R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX4be8jUxig14H
 m19Q0EnUIP+w6HkRNG7rtv1aFcrFijWI6szp2CDDFZ2Kzs/N1+DxtgU53dl9hjqGiLKWWgo0VZ+
 HyVBkgRh5xyDUKOP4yRns4PO74Cv9llPfnplg6h9ZF/nzze26qhtEZ7APPKNv9YE9eTj+0WPgpr
 VZZiXs+koZIUH13/sL+gUs4Zo49rpy7sMyCVAbNp9LKO3Xe45tVwg7/lut3q3C0dihuiPGMX0mU
 24PJVjSpHLgnPWN70ApUCI2Erq3nl85m8X4zcN6QMAR5mzr9Yj9EGd4TSVdsYOMPpqtGNgv6cW2
 9WGsa3XUBLGaGfpfo+NCEsOtCXv6EMmuL6kgM3Jn9slMEuxRQoN4me9tDKyiywRTnwKpnUoPGZv
 SOqcLPHqZHN/tnZcfsP0GN79dkPPm5DgXJkws/s80+ONo/wpzk91mKeieb7bKkDYqn/wBSoT9tg
 Z1xLuWpMj+Vp917z5zg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280041

Some SoCs, such as SM8550, pair the DWC3 controller with an eUSB2 PHY.
With an eUSB2 PHY, the DWC_usb31 2.20a user guide requires
GUSB2PHYCFG.eUSB2OPMODE to be set in host mode for USB2 test modes such
as TEST_J and TEST_K. Without it, D+/D- can stay low (SE0) and
compliance testing fails. With the bit set, the controller changes
opmode and utmi_txvalid on the same clock when opmode switches to test
mode operation. The reset value of the field is chosen at core
configuration time, so it has to be programmed explicitly. On cores
without the field, bit 14 is reserved and read-only, so setting it has
no effect.

Detect eUSB2 PHYs through the PHY type reported by the PHY framework,
and set the bit for each USB2 port whose PHY reports PHY_TYPE_EUSB2
from dwc3_set_prtcap() when it enters host mode. This covers fixed host
mode, role switch through the drd worker, glue drivers that manage mode
transitions themselves, and the resume path that reinitializes the
core, as the controller can be reset across it. Native OTG programs
PRTCAP as OTG, so set the bit explicitly when the OTG state machine
enters host mode, including on resume. The setting is only needed in
host mode and is optional in device mode, so it is left as is when
switching to device mode.

Update the register under dwc->lock, as dwc3_enable_susphy() does, and
take the lock around dwc3_set_prtcap() on host resume.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/core.c | 30 +++++++++++++++++++++++++++++-
 drivers/usb/dwc3/core.h |  2 ++
 drivers/usb/dwc3/drd.c  |  1 +
 drivers/usb/dwc3/glue.h |  4 +++-
 4 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 46d793d20576..fa3ada172347 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -161,6 +161,28 @@ void dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 }
 EXPORT_SYMBOL_GPL(dwc3_enable_susphy);
 
+/*
+ * eUSB2 PHYs need GUSB2PHYCFG.EUSB2OPMODE set in host mode for proper UTMI
+ * signaling during USB2 test modes. The setting is optional in device mode,
+ * so it is not cleared when switching to device mode.
+ */
+void dwc3_set_eusb2_host_opmode(struct dwc3 *dwc)
+{
+	u32 reg;
+	int i;
+
+	lockdep_assert_held(&dwc->lock);
+
+	for (i = 0; i < dwc->num_usb2_ports; i++) {
+		if (phy_get_type(dwc->usb2_generic_phy[i]) != PHY_TYPE_EUSB2)
+			continue;
+
+		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
+		reg |= DWC3_GUSB2PHYCFG_EUSB2OPMODE;
+		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
+	}
+}
+
 void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
 {
 	unsigned int hw_mode;
@@ -183,6 +205,9 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
 	reg |= DWC3_GCTL_PRTCAPDIR(mode);
 	dwc3_writel(dwc, DWC3_GCTL, reg);
 
+	if (mode == DWC3_GCTL_PRTCAP_HOST)
+		dwc3_set_eusb2_host_opmode(dwc);
+
 	dwc->current_dr_role = mode;
 	trace_dwc3_set_prtcap(dwc, mode);
 }
@@ -2712,7 +2737,8 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
 			ret = dwc3_core_init_for_resume(dwc);
 			if (ret)
 				return ret;
-			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
+			scoped_guard(spinlock_irqsave, &dwc->lock)
+				dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
 			break;
 		}
 		/* Restore GUSB2PHYCFG bits that were modified in suspend */
@@ -2746,6 +2772,8 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
 		dwc3_otg_init(dwc);
 		if (dwc->current_otg_role == DWC3_OTG_ROLE_HOST) {
 			dwc3_otg_host_init(dwc);
+			scoped_guard(spinlock_irqsave, &dwc->lock)
+				dwc3_set_eusb2_host_opmode(dwc);
 		} else if (dwc->current_otg_role == DWC3_OTG_ROLE_DEVICE) {
 			dwc3_gadget_resume(dwc);
 		}
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index d552d86d4e2e..0abcd8aab61c 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -300,6 +300,7 @@
 #define DWC3_GUSB2PHYCFG_PHYSOFTRST	BIT(31)
 #define DWC3_GUSB2PHYCFG_U2_FREECLK_EXISTS	BIT(30)
 #define DWC3_GUSB2PHYCFG_ULPIEXTVBUSDRV	BIT(17)
+#define DWC3_GUSB2PHYCFG_EUSB2OPMODE	BIT(14)
 #define DWC3_GUSB2PHYCFG_SUSPHY		BIT(6)
 #define DWC3_GUSB2PHYCFG_ULPI_UTMI	BIT(4)
 #define DWC3_GUSB2PHYCFG_ENBLSLPM	BIT(8)
@@ -1629,6 +1630,7 @@ struct dwc3_gadget_ep_cmd_params {
 
 /* prototypes */
 void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy);
+void dwc3_set_eusb2_host_opmode(struct dwc3 *dwc);
 void dwc3_set_mode(struct dwc3 *dwc, u32 mode);
 void dwc3_set_role(struct dwc3 *dwc, u32 mode, enum usb_role role);
 u32 dwc3_core_fifo_space(struct dwc3_ep *dep, u8 type);
diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
index 55036466ec7a..d4efed1f4983 100644
--- a/drivers/usb/dwc3/drd.c
+++ b/drivers/usb/dwc3/drd.c
@@ -380,6 +380,7 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 		spin_lock_irqsave(&dwc->lock, flags);
 		dwc3_otgregs_init(dwc);
 		dwc3_otg_host_init(dwc);
+		dwc3_set_eusb2_host_opmode(dwc);
 		spin_unlock_irqrestore(&dwc->lock, flags);
 		dwc3_pre_set_role(dwc, USB_ROLE_HOST);
 		ret = dwc3_host_init(dwc);
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index a3c8d339f050..d57920deef71 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -171,7 +171,9 @@ void dwc3_enable_susphy(struct dwc3 *dwc, bool enable);
  *
  * Updates PRTCAP of the controller and current_dr_role inside the dwc3
  * structure. For DRD controllers, this also disables SUSPHY unless explicitly
- * told to skip via the ignore_susphy parameter.
+ * told to skip via the ignore_susphy parameter. In host mode, it also sets
+ * GUSB2PHYCFG.EUSB2OPMODE for USB2 ports with an eUSB2 PHY, which requires
+ * dwc->lock to be held.
  *
  * This is usually handled by the dwc3 core code and should only be used
  * when skip_core_init_mode is used and the glue layer needs to manage mode

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.34.1

