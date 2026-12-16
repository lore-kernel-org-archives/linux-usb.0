Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382049;
	b=KjOglwfco/9lwCUT64bC69mG989NTz5D1SKOUsgT2PMTe/hBXICoNeMq1z5Rwyb80By4
	 xMRTqMq8dBbRT+vr7+i3YB/3VuT/k+PYovfuKyPS8Zn28ypXzbr0T+6clUXMcmrHSurfn
	 RzxP28JoZ+22F0sKh1EXI/gkOUwrs+qzMusU8wvG74ZOSdNeZoNouoiNwILK1F98CQnDX
	 rOaBZYANfqb7V49qcAnaKiP2igfEk5PCMpcxYiEV/tsXHozq0Vs6+vjhSUIz6gZjG6PIW
	 ufnTP3uWw3HuV06FrkTwj2ybijYJcmpXLjH+APrjAaL/1X88RUKapSTpL2XXQc77mbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yowUPU6+l5aeGEJxyw5rWcrwjpKmqYnYPucpUsXGXPc=;
	b=zVJbV4NJTKSESl8wsD/VjawWZaDOBIj3aGvYpIAJh48pS6WUuGwdM+gDagEa0kDU6gAT
	 rq7gYjHIB9okFu76iPcd8UftM7xy8Mn1/OEz26YjQolvIG/4s+h+fX1/9nwq+hB7Zu+IE
	 CIIh8bFOUypZR0knzbJTiIqHG8672h/pe9hNbaObjiCexfZh1qkKAeBM3TF3UcrajI2Cj
	 sT9pOnKNoRcffDpiskZHUVw9lY6u3YzOzKFBJ0E2qnclee8Q6g1DHMZHhntg5VNKc+zk2
	 1UpInEtp7U2o2QBnMPzLWimk/Ee6EhosLj1XethqbVYpWxLOLqELcRzHDwBblqTAuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQEP4i57;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VuaO3OA/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39F7606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 00:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQEP4i57;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuaO3OA/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGReH1178770
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 00:47:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yowUPU6+l5aeGEJxyw5rWc
	rwjpKmqYnYPucpUsXGXPc=; b=cQEP4i57pULBNZ/tiyQYoXEilwwhnOBwaFGmTS
	a1vF1OCS8LmQv8hbsuni1xkKL4jaQSzLhXsUH6Za1VpD9AknvQVj0LJtJlA9vzR6
	KglycvlN1FTOBbXFzXg0b3X+KyJgzT0QJhVYoqTaEqfUhEyjaskUnbAzNpUyFSGn
	mMzCrvD1Fzv4KDm5Tg3XRzfdXsgTXKGj4MiS3cjV4W1ut2lBr3oKW4eNQ2dKSFNr
	Siq83s9iza05Uvkc65r/vns4tUpnyHSuhc8aokLDjfLnIc2QkYOeHp3thmcQKE5Z
	rxmeDrfRQ+Y8x6utnrKsa5u+wAaYUyytDSl422ObVDse5b0Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfs2fv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 00:47:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602a8d7ca4so23835821cf.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 16:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797382047; x=1797986847; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yowUPU6+l5aeGEJxyw5rWcrwjpKmqYnYPucpUsXGXPc=;
        b=VuaO3OA/UYxxIzETDArn1C2SLxAbJuxzz5sNKAbmfo1YDX8Ai8zJd1MXN6MPB3aJZx
         jggBm2vzmbGFgQvCX3W9gGapBYNU5g6BnEsrv3ucxjkDey6UZXbgv3TL0UOIrDqGvwlV
         kSPkMZTk4gJ9x/tGEMiwr0wHAg3bdKIjX1HmtijM+gIl0p1xCZ185gY7CZe+buYiXgHS
         okmVGPOSZ1zVl8T4/s1/KbHTPbF/AhBGSTkfA792YTCjTv6PFxQmiI64Leo6ayO/8+hd
         f6Zk0EO6UQlYfjZkhBmdXcpPzUMiMHL02wbYB28AZuXpo3rUYtAadTAKhcBWry/Sp05p
         r+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382047; x=1797986847;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yowUPU6+l5aeGEJxyw5rWcrwjpKmqYnYPucpUsXGXPc=;
        b=TLgquToj4/7f3u6m4vI/MzVDk9PwOW/3WtL3Ya6P644QxKKTZMQXO6XmM8lJEHhpni
         EmAxVRu8Tox58w0MpROPgKhhX69w5GsGq19rfTPhWAqZS/01EfUJErLaIeWowZ6XjnTm
         tmbhPCLH3NFm7HlUujT2NLBreQuh0g113kC/a1vckVBgmwFtKhzqqJ0C6Xxag+IOHuGC
         aQTs2mPdDOqY8u0UfG4P0kKkFN+CbLJAgbNLuGGKGgrvFLDDVb2EEOAcQQuDFE51bN1A
         biO/C1q3z8Uqldx4ySnUjbbFWK1Ho0K0al+TIyw7TFlgkGgoBXjUIJgKyVU75YqB6hix
         0gCQ==
X-Gm-Message-State: AB4q+uGMf6daYAuIB0fb56gZYc+wz5OZ2T3pr2G56ymbexGxFT3H/Ism
	2kNvytoKq05fvknubjH0vKJg1RKpDMTJanRro8qWIFFyzVP9PWTNB99sB5C3dR1AOPnxLSLY5E3
	VlDvv27R+r5GmF5wX+MTAtAl5+AcK+GRDFpZPU33AxNDFYI/3L8DmSzHG1rm8AcGDQcmJKtg=
X-Gm-Gg: AZFdTZfQy4RpDcPQMVtKvYT8OoCPBE9e0cJTNQHrZtbza24fqv4onpUdqS1LNtHrHYr
	BoKTy0Dvdq5T2gphv7xPMHlu5wy2W/u0C3pqIfUTJ8m05umKo7mpfkaAtZndhL/a4tru84yCXRB
	VYRHq2RYzJf7FQnmH1+QPZT+3y4k7lSPMxcighnG6OtwDhC4WMipGRoQVHqR+5ay8CFXooP1o4L
	qSPLLbMCiJIK6f3kplzua+H0FGdRRyQmPtz8gum166n92fxzGH8hiy+7I6MLUDG6yVAJuC6w045
	QfKIYGpJW8N6UczIfj5a+blDUYPyww0jzBh4qnYxoQIei0H7uBlgyiTuKPbnrlQtTX+JunKSm2E
	O+iPtkQas11rLj2H36vS96JYy9Vk65CA+nSOv0ZZeaoMpEKHG3w3IYUbsjpLEqBBsKGmjyCswH6
	GxifrnddbjyQlXYXCMR3pVXxYSzXHsVjiAUsMM+cGBJs4IcjCkQTYM8cbHp9i6Ve5IudKcRfma
X-Received: by 2002:a05:622a:650:b0:560:3107:4186 with SMTP id d75a77b69052e-5603fd21edfmr8801431cf.2.1797382046931;
        Tue, 15 Dec 2026 16:47:26 -0800 (PST)
X-Received: by 2002:a05:622a:650:b0:560:3107:4186 with SMTP id d75a77b69052e-5603fd21edfmr8801101cf.2.1797382046330;
        Tue, 15 Dec 2026 16:47:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2085sm836847e87.16.2026.12.15.16.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:47:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:47:20 +0200
Subject: [PATCH] usb: hub: power cycle SuperSpeed ports that a warm reset
 fails to recover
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
Message-Id: <20261216-usb-hub-ss-inactive-recovery-v1-1-f6bb032c1338@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJjfIWsC/yXMMQ7CMAwAwK9UnrFEIhFqvoIYmtSlZkiR3USgq
 n8nwHjLbWCswgaXbgPlKiZLbnCHDtI85DujjM3gjz447wIWiziXiGYoeUirVEbltFTWN9K5pxO
 NRFMfoBVP5Ulev/56+9tKfHBavyfs+wesVYPogAAAAA==
X-Change-ID: 20261216-usb-hub-ss-inactive-recovery-978959d99f86
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4564;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oOQk9PU1XDWXY6GJOVfeqYzyzTmSN31sFL8fZP38Nbc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrId+aI03nNCRIulWK7X6Uk2K6BPJXyMc1NdFZ3
 x5vIPOJgjiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHfmgAKCRCLPIo+Aiko
 1S+3CACvxa1Fz9DU+BDrdOSCYZ6H5wnpMsUkEAZiTWVaQ7Kd/4I5bHiYn8X/sTnMCgreVwINAsv
 H61VOjV78OPfNGXe/gcR1DzaA4KQ+2kD7G12H8XzDygg68MxHYz3Qv0i/lLfN+HiCzADboQUxlG
 6AeV5Gh8+arlWjybdWpr1/Z9S/ALwXnxW2JFjIzDFNY1ULkTnqFx5kyQu6zoBquwMraLwcYHO66
 8knzXrSSWgPjaeVgv/wtHNIIp1wtn2Y2WUACC6AByguNffMx2qmfaqEAxWf3Mc6gt81Q9qCY55B
 QYEKRcFB9YiwpG/5UtBGqFLbbhoJqTGcIMdKv2hlaxZz4w0v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b21df9f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=i7_2kO_0rZ5gJchI:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=eEH-SKI_BVdyltutfbwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: wq9-XEeavk3Ksw6oEVAMQPkLYJVSW6nv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMiBTYWx0ZWRfXxUFXndmEurSr
 dt+MAcws0w9U8b1V+OkAB057IaQRrOFdvnYbN+2aO8A8UTEVl17IyjgjwIBYpV9xIN2t+KMQN7K
 3n5irwmauKvKU8fbi8BnzhniKngYdzKikhxT9cxOH24EbTMJhge86zZzqmEHryh/+S01ZQqjmJW
 hlcJ2Wv5PrLcsWBwz9RYbTAqSGSbWNxHeM/6A+7Q7jcdndHw53hRzogJnm2V4nD6CTK5q6Uro0a
 eWmtLWVbXwklV/EWkm4mq33CXzVeHYH9tGzMX3GwrR/xrEZzvPtJjcBm3y3ZPCM+DmaogjtCr3r
 XtrFvkddA2Yq19KbeT6EHiXx/Ou1mwevlpMYWcjOiLMyXtHfl304h7XzUuZX1Xm/11YlDxN7Pwk
 K5qeBMl4iaZqwZeKbhgkzVZrVoxfaMdEYRRqKrIfLev4qUBMCAtnq9kklYHmBsVCCoQNFErQZF0
 tLJglnpUPHd/aYJEv6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMiBTYWx0ZWRfXxYgQDWJDmVAL
 hIQasLMpAvUngFXDMl599WRrdsRnyRG6t35iAe5cMfqgMAq3csgc6ODRGy8uT7q7gfqjBZCA2r3
 Bao/qnz2bcTnn1jWtmpqqo3i4T1MswE=
X-Proofpoint-ORIG-GUID: wq9-XEeavk3Ksw6oEVAMQPkLYJVSW6nv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160002

When an onboard SuperSpeed device leaves reset while its hub port is
powering up, the port can end up in SS.Inactive. The hub driver then
issues a warm reset, but on some hubs (seen with the TI TUSB8040A and an
ASIX AX88179 behind it, after the onboard device driver released the
AX88179 reset during hub enumeration) the warm reset never completes.
The hub driver gives up with "Cannot enable" and disables the port, so
the device stays unusable until the port is power cycled from
userspace.

If the warm reset of a port in SS.Inactive fails and the hub supports
per-port power switching, cycle the port power before giving up. This
takes the link through SS.Disabled back to RxDetect, after which the
device is detected and enumerated normally. Do it only once until the
port is reset successfully, so that a broken device does not keep the
port cycling.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
On the APQ8074 DragonBoard the ASIX AX88179 sits behind a TI TUSB8040A
hub, with its reset controlled by the onboard USB device driver. When
the host controller is unbound and bound again, the AX88179 leaves
reset while the hub port is powering up, the port goes to SS.Inactive
and the warm reset issued by the hub driver never completes. The port
is then disabled and the device stays lost until the port is power
cycled from userspace.

Power cycle the port once when such a warm reset fails, which brings
the link back to RxDetect and lets the device enumerate.
---
 drivers/usb/core/hub.c | 40 +++++++++++++++++++++++++++++++++++++---
 drivers/usb/core/hub.h |  1 +
 2 files changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index a435912c2c60..0ba11a044a4f 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -3168,6 +3168,8 @@ static int hub_port_reset(struct usb_hub *hub, int port1,
 
 done:
 	if (status == 0) {
+		clear_bit(port1, hub->power_cycle_bits);
+
 		if (port_dev->quirks & USB_PORT_QUIRK_FAST_ENUM)
 			usleep_range(10000, 12000);
 		else {
@@ -5772,6 +5774,32 @@ static void port_over_current_notify(struct usb_port *port_dev)
 	kfree(port_dev_path);
 }
 
+/*
+ * Cycling the port power takes the link through SS.Disabled back to RxDetect,
+ * recovering ports that a warm reset fails to bring out of SS.Inactive. Do it
+ * once until the port resets successfully, not to keep cycling a broken device.
+ */
+static bool hub_port_power_cycle(struct usb_hub *hub, int port1)
+{
+	struct usb_port *port_dev = hub->ports[port1 - 1];
+
+	if (!hub_is_port_power_switchable(hub) ||
+	    test_and_set_bit(port1, hub->power_cycle_bits))
+		return false;
+
+	dev_info(&port_dev->dev, "warm reset failed, cycling port power\n");
+
+	if (usb_hub_set_port_power(hub->hdev, hub, port1, false))
+		return false;
+	msleep(2 * hub_power_on_good_delay(hub));
+
+	if (usb_hub_set_port_power(hub->hdev, hub, port1, true))
+		return false;
+	msleep(hub_power_on_good_delay(hub));
+
+	return true;
+}
+
 static void port_event(struct usb_hub *hub, int port1)
 		__must_hold(&port_dev->status_lock)
 {
@@ -5880,10 +5908,16 @@ static void port_event(struct usb_hub *hub, int port1)
 			dev_dbg(&port_dev->dev, "do warm reset, port only\n");
 			err = hub_port_reset(hub, port1, NULL,
 					     HUB_BH_RESET_TIME, true);
-			if (!udev && err == -ENOTCONN)
+			if (!udev && err == -ENOTCONN) {
 				connect_change = 0;
-			else if (err < 0)
-				hub_port_disable(hub, port1, 1);
+			} else if (err < 0) {
+				if (hub_port_power_cycle(hub, port1) &&
+				    !usb_hub_port_status(hub, port1, &portstatus,
+							 &portchange))
+					connect_change = 1;
+				else
+					hub_port_disable(hub, port1, 1);
+			}
 		} else {
 			dev_dbg(&port_dev->dev, "do warm reset, full device\n");
 			usb_unlock_port(port_dev);
diff --git a/drivers/usb/core/hub.h b/drivers/usb/core/hub.h
index 9ebc5ef54a32..ca63d19d176f 100644
--- a/drivers/usb/core/hub.h
+++ b/drivers/usb/core/hub.h
@@ -46,6 +46,7 @@ struct usb_hub {
 							children */
 	unsigned long		warm_reset_bits[1]; /* ports requesting warm
 							reset recovery */
+	unsigned long		power_cycle_bits[1]; /* ports power cycled */
 #if USB_MAXCHILDREN > 31 /* 8*sizeof(unsigned long) - 1 */
 #error event_bits[] is too short!
 #endif

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-usb-hub-ss-inactive-recovery-978959d99f86

Best regards,
--  
With best wishes
Dmitry

