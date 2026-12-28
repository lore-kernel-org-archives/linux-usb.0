Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481045;
	b=tfpnuTgLxWx2njgwZMnTflyTriTq0trmTUSR3icAsvhfLro0uwj8R9JtHT1we4c5xAvP
	 /BBLlAyjkrB3f+G1txI1r34OLNJKboOvUilqO3IczB84xTDwe4ZCsu+AwhKYIuOfH+DQg
	 SmSY+qOaDm3p003+d1LCsT8njxWFYskQJRyKyjW0ffN6PBNDuQP9Ie1OtJaD+3veZYasG
	 3VDWSzyov76PBgIxEctH/kwXApm9tR7UyOBEe+SbATnzaQQZUsRLdeselEt+45pZo5PkP
	 H/O19VpCwMk5fQE/1cnGwnn3nDtts0oFRuq80iqXNIlo5iyeWdWktVCFuviPek72sTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
	b=1pjZaQCbCeJn0xR5HENzpDeTbZ6VweOkKtPQJ0NpX+2ZQZDkFHQXnszQJ1hD1urWeHsL
	 u67YZIUnS+uUD1g6gP52hMQE9FZeLyWVh7eJBwcslE1MuiU7qW5XmS5hQPnSLcNeQRm4C
	 onCo+SQPlu8p4ru9iN4ubBYOs/5ggOyfvOwAeTCwh39FyAn4B8tZ1q7+tYhyU9p9OvUJh
	 TyAjzLdDsjJRpes8E/uhb55WnpM1KzhVyLzj9BTNd9Vh16i9wPbgpFpu8SAUCZseU0SxT
	 D373pjNyBPbR6B03+atyUQElHBwqPmRtyEv4ShW1iaXzbhH3uwH75mP+n1rQOw1AdzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Xs14S/mg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDVVqhYD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54237606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54237606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xs14S/mg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDVVqhYD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFl4Zt1198051
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wK0Q1/F/hu+KLwGRvjO3vK
	cujFf9bxdH0yoVzWU/Lx8=; b=Xs14S/mgPberXZP2W9A/dhfK4/nrnlYz5gqt+4
	cQZgEjosbiKc3pxgEmz9/N+8x11COQq3uAV7UOvtradNPKRYGorFJHfO5792Ch8E
	NTgwamUCYFa3uBzbfOo+zyxn5o7BKInGPO0d43eY0Z/PbpWkftzY4XSUq4DIG8ng
	g7vBhFxtbLgxu1THZkMV+iEpEWUtDjFWPFgc5QiCYOYmrdA/OUdRGjR9EFyvN/HD
	UwFzO9Lo3+AVdDwtXLQtfLD9CXdU9gtf4gJQbeZYqkJytVzfpIldWajPxj6sMsE6
	JZs9oo4RDdpyVGbz40iuK+UmGXzSNQpqZBlCCxqV/MAut8Hw==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rsmre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:04:03 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86656b46b0cso3290460a34.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798481042; x=1799085842; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
        b=GDVVqhYDiVpL0PwP3+VTDQx7zuj+Y88JxMxpn1wVq4EfP2KSbEN7JJ7+5s4lj/6Gzh
         Re30pVLr1bYjSI4xoHPC2+iWdD3bJ9F0JNK2Acup6qoBdrzU7yn35Z0JwnimspdXtzKZ
         CU0LmG0VwnvyiiEeHzNjBhwEVfOUlR8F6S7bvC7GQspk0BiibQGbRijattrnJYBgMgA8
         TPYXLOUrKSZlinbtbp6XE2L9Ax12Zn3JIQ/QwvwmLd5PPN/4P9tjKc+IcmFW8IlK5cst
         c71eRHXciDhvVqKbYBYPZb06X7T/89wDwhQiCN7hNflDmqKjYBccKb0MMlCUIuLkRK12
         x/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798481042; x=1799085842;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
        b=r5a6+v3NtRHYzMVd0v10J+6AQoIBgW3uDeon9KIi/EedGM1cCG1iOOLcgiSlkBBlKD
         7adjArg52RaxnDerztI2yd3KT/b/dnSpYIMX05qhMGWy89Hy9/2mnClGQ3UU5NOYemkE
         Izu1OCWi4wsvgNFMs9XnY1HA2xs3j8V+H+g41ZB8h0+YtBNvJTGbQFQR7KhxJQCRHWsd
         NHkOGo2nbB4ib07d5awUbe/8FqIXabTZ0ojiE0qreZHIg7UEehlOKovoFzPnNKc+QeT5
         HrqRCKg9Ua7hy06MBybxR98yM4p9/oAYFijaXKmNcjoLFDHCkOBKYXQaZM68n12DGmQo
         e8dg==
X-Forwarded-Encrypted: i=1; AL+hErF5frKljp5MGgem1g0zpyMivOKg13EE1B7W7O6Uc0rb0gd0mQgzi5F4oCna+RxssACM1RLyy4TWnwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHdCmDH4DisdrcaWzKTyqHmhUCer9aF+0yaAI0IUZpQOHf6zAu
	iJlSmtn14m/fzHJBI4ABhr+0aG4VXKZL8GFHOZcVFx7BddbYBcAr+drYJDqJqAkWxO7FOL4DBb1
	g6GmnEj4FZ6VeJYmnu3SMqSwa/wseAtAqW+xr2BCd3mZZOUtdj9Y3XONzsB9kTps=
X-Gm-Gg: AZFdTZcCW6D8Pi7XaREJWNPEpt/tBh1sG3x1NFjXhKxVm9gS8yPlq9QhusB/GVTnQtj
	r6UoMd6KzLoRDVqfY/ISOBV133VCNlTqsv/0aVpQSqOtsYcFze0M0zsGv2egJfdtCQWtwlkqrfi
	dJ9GnlxZc890PtOriUANkHDedCx4qZ8mA3iV2K4bvF1OtE7YKjgJlNz3EXmT6L1h53f7yuphLNo
	jzbZcXuRY6BHr5ZqjpkYfDk7FAjfTJbjqU4uPWgUj54vKSAh3Io9EJiVVIOJs1s+nIZ4+l11qEV
	HKvQ+l6IOb+vIAs0dP3SF/dZF6tF6gUFElTkVAHb2ILkVMxxOi1H8cX+SFeLjnLpoXBEnCHrU18
	G/23B/F59UM2+9eaTlBuW1lwA39tQlCpDtgbGd11FtAIIRaEOwDu32QfP0JZ/j7RtBB5eO9Ev4/
	rF+6XT
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id 006d021491bc7-73ac5dd3fbfmr14334198eaf.41.1798481042456;
        Mon, 28 Dec 2026 10:04:02 -0800 (PST)
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id 006d021491bc7-73ac5dd3fbfmr14334168eaf.41.1798481041844;
        Mon, 28 Dec 2026 10:04:01 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73533a37552sm18005575eaf.0.2026.12.28.10.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:04:01 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 12:03:52 -0600
Subject: [PATCH] dt-bindings: usb: qcom,dwc3: Document legacy extcon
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
Message-Id: <20261228-db820c-extcon-v1-1-6eefed91c2d3@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVhSFOuIhZMB2NR0iIScXfF8
 i3+vyCwFw5QJxd4PiTI4iLyNAGaOjeyEhsNmKHOEY2yvcGMFJ8bLU7pShs7EGJZIMRm9TzI+f2
 a9nfY+5lpeydw3w+C1D1GcQAAAA==
X-Change-ID: 20261228-db820c-extcon-6968dfc22432
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1936;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=+WnGqV2wRexZDA5gtEVNHYNu/G1QkuOrazcl3xwODjU=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrMqSRtQK1u4ML4DUBJ1gThY/oxOuCnQgOYbEUI
 7d4lN10HcSJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCazKkkRUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcXOVhAAnE4l1H/Y1q7cEQfnq7ELzbFOt9IAsuu0bwyA5E7
 UMIGVA+cntwnba6SLXeIF9mGbynzq9dZ/eEgWwOH7q3oa1C8P/QgKcTIT5UijLXp5anchfcwhlj
 qQpnZYkkn+lyokUf4YoNIBqFY00gaAPTIkDmPIf8VSu3zwD+AV0kARQ9auFxmwgSiVoAUPFGTex
 jYd5KtOb4xtxnJ2gFas5bN+Z8k9tWHgbVaR/Wnn89+7iE7F9jaDBMRnZtjnYE8iq70RPl18f0dr
 +dXRhgVXfTEI16fntQHCeTqxBza8jDmUkZrX25zzH64k/JA4xYexcU4S07/LF5aXGeFKAe8son3
 EYfjS236tceWkWemgK/QvPZAn7hHqUQT3ZzUuoy+PJHKqCW45iXq/SfK1Hf/35zus303cnGzLz9
 9VDM9cp57fHUHQOC0jJ8RBvxHvFrciQCi411Qgn6N1BaMX8kdKq39Gq57NYiLNUarC44KLxMS4p
 8MpOnJMt3HuJcurIS6HNIW19QMy+7bTVnlSAStGOy9y3WxliP7Cm3/+JBJvjDSlmdWqou6L7cKJ
 pM+WqDm/3LY2L0tBMe3bO9yxwUdowbl+9rJBDsSLuR19JPlXM/DGKzqXEldw+vsH3nVDxOnkgMh
 Z+NIF/fM0rlIuhVRXmEsJ9AGfn/qx1YlmnbQRhD+m0uo=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX/eFKMPUggqEU
 ecrKcvoIXyuPjDFC+B2XVC7HGvdnD8Ag87KAqUpstew+q2YPQqy5cXbdHAoWZJCCHNZ3d09gNMW
 cWvSADAmI0pWmWRHszVmPCZq2338GL/SxssqKc8wxZcIzbiUvOm+/fa/OvBttWYm/wfaSTiHIvU
 igzaemTX4yUqhLbEd1ChrMPcSKryXskr0AtRgdPXOcHVOyWwUmQHLLnnY1kmx+CYOhrjq53NWKW
 hfLVA5DauE7v6rOykQXGQOtmHajWEYO7DZh5/M4iIRLdNvLMtfSyzIh2jKRzgND3mDpWrbPhW8C
 FXcZTOB9ZLY2h63+7tfHoP8yOXg+dkzwgnyoaSV/54mugMjLs+rxYj49LEIiJbE1MdaMJkCP2v4
 W1BecPDwOvsVHBzMWAh2OJsc8PQQA9RXQU2KuLu0hhF+iubYgAWG2c1O3ZEXm5vN3jA+IRGqGE3
 Jf52mmvtMzkoaNZ948Q==
X-Proofpoint-ORIG-GUID: uQK9a474-MSNVKgkBj-bwaLGdDI1iYS0
X-Proofpoint-GUID: uQK9a474-MSNVKgkBj-bwaLGdDI1iYS0
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b32a493 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=0BEgQ9FeCIQ-BEj06JwA:9 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX5Klkz0aJSYkx
 ua3i/c9hKEat7gyDsa4uHFldDU44tdPao5o2wrTijC7BgOxwerz/YtnJT5fWa0yMyArY0WhvfrE
 iM2ee2Usc6ymajBfG/mmEtWOfy2bMSk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280070

dt-validate rejects `extcon` in the Qualcomm DWC3 wrapper nodes on a
variety of Qualcomm MSM8996-based boards, including the DragonBoard
820c. The legacy glue driver uses the glue's connector's USB and
USB-HOST cable states to update the QSCRATCH VBUS override, so removing
the phandles or relying on the child's extcon would alter runtime
behavior.

Longer term these nodes should be migrated to "qcom,snps-dwc3", but
backwards compatibility would need to be maintained (at least for some
time). Describe the existing one- or two-phandle property in the legacy
wrapper binding and mark it deprecated.

Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,dwc3.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
index 90daee616880..a9152926891c 100644
--- a/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
@@ -144,6 +144,19 @@ properties:
     minItems: 2
     maxItems: 18
 
+  extcon:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    deprecated: true
+    description:
+      External connectors supplying cable states for the wrapper's VBUS
+      override. If only one phandle is specified, it supplies both states.
+    minItems: 1
+    items:
+      - description: Extcon device supplying USB (peripheral) cable events
+        maxItems: 1
+      - description: Extcon device supplying USB-HOST cable events
+        maxItems: 1
+
   qcom,select-utmi-as-pipe-clk:
     description:
       If present, disable USB3 pipe_clk requirement.

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261228-db820c-extcon-6968dfc22432

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

