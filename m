Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146561;
	b=wF6QtDUk4x+LYIo/8UlxJlJCPOG81Fu23dUu3e20dAgIEPveFdjidrdqqlku0ITNBxh1
	 KnHJxUgZi85bAj0QToQ+LbhTxmWsLEiiS4uuBfhTSTwXWZAETRRd6kjN2HAKDno3w18LX
	 M6yXKVdeDWyx+Jbv5Us4S2r50zrKeJ5GkgLEDsmOuBhdVuV3YPlVUdxS1U5KSfR5DFRHK
	 0Vf9joxjlhJws/HHcno9uxT0y9dAnZBFXimYkToy0e+HSPRtreCpIiHWTm5INMeuUL8Pa
	 YWiG1PxTJDRj5PgAXfuxbCwivUTnfStgQo6PYYDRjd9i1FM2rqIi/Yno/f5qojnR/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UNoGqrX6L1eFr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=;
	b=A/4f9vTGGq9H6hodou2qHI3zavFiKACaAkrYdMNmWpP4l+CyZsPr6HXPNcmr6sKsZG0Y
	 UspF0uIptqgsi+pb1DIWQSzuboB4IMvqor5LeSdyMk2PhEc/aDzAEI4XhQVhqx6vMqWjO
	 gGah4uR34xtid3B/CE4rI2fSUqLhMwVTfG9heTCW0MB9ESUGJk03XOS5Y/lHVfHvoikTz
	 QJ7lmMga6LvmHPWAMWSWyy3pKAeXhXrNFhHfpdfYjAWjY9ScGgglVqp2IJy7TPY7yGZMz
	 Xwmy3tgKVZGn8BlO2X3906EPuzFAGEAv8Il8WaBU+VjMmKxpg1hFBfx0dnWk+gv8GiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IsS3NZM5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpAS2bSO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B329E606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 17:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B329E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IsS3NZM5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpAS2bSO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1H2qjJ2263371
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 17:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UNoGqrX6L1e
	Fr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=; b=IsS3NZM5gfug9OLJLrIvqBAOirw
	k1utdfqzRTcyZisMeo1nyR6c8zIZ4RQba1vD/vUj9kANvzcxyzrca/Vc3tYZ3Fal
	Qp89ay1QBiuMW9gJu3QVcdTnAl0obQ9OHBqQQtDrRknVE/Ltj3/wQH2pQk4ajaVu
	zSY7ujjJnQe7dIoTe9fQ5u4B+FZaL+iSDMAXfmIVbvHczwLHI9uTm3H2wVpIYTfE
	2Brl51aTB3Gr3ZvcL5YbFT0htTTvVpQcegJxd716dmdL9afcNMdNbxiGaR4/WHZA
	xlAZuuU/G61J9X0Cb93yu11ndWNUTouP2+5m+NEwSUzSIaKwu8Wv+plB5cg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vg5g8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 17:35:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so6876124137.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 09:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146559; x=1796751359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNoGqrX6L1eFr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=;
        b=OpAS2bSO5arhfsBHB1vnAtkLIdYDb4UkwPh+vV9S7sa77ziAk37C3aZPhXqqOzgj55
         Kh5iPmVoz7FOzpYmirZVv1UmuQiBdkj3Zp5pMkzHN1YN6NgJuQRwiSjHQ+afI9NDq+ud
         JKGGXD7iYnj+DMtUZSiQXVqzjxWVnWtaXaPdXOHNIk9X87fb/7njH6RkBehjXuPULi33
         6LH+JseGyXDe3deOAPtAo0cighPnrOYONAKUtScEQ0bzEqwijU9Ti5D3tPvGrl7pw+GY
         T+WOjEMgL7kiSaLRJx5QCzn8K4UcBIrJelFFEsYgKcDwLdqsEcngqv/6UAWKTukONaoV
         jaSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146559; x=1796751359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNoGqrX6L1eFr2fNyeF+tW8mlYlgvo2C/oITZD/jjrY=;
        b=KSibuolmWdR4b9QhIhs7sunhs7RW5Wxdbf+RBqiN1q52lbdhR/dYnd/Zr9ebedByE9
         H9ZPNtR8TPrwvS0thw7QjGQgkgje2kBnBSZhAD4juF/+WUEsn6NrBViXB6h91j4RlCaj
         HhZ3Qq8b6PdWRUpiYXs+rpB7MbofyBmFIQsXs7v5s/TkCINuHSwiu7Vp5zhk7grUbqN+
         pfhK106xTNvlLvO1QxvAE9wx9vSo86vcvWqpnR2LdvY8NI5TgtUhE4jEzoKku3BUQWPe
         HYDR8R83dkTC7RlQO1rDhIoSYMtuYYOiCRTQWJqNp2mE7nYTHkJFzmrEKYDxXxmdRUw3
         on1Q==
X-Forwarded-Encrypted: i=1; AL+hErHiP8fao6qVunN+l6lNIFQehx0bluLfKLQZsdU/ibP0QaqoS+QOAy15LqHNzBhQCwBx9MUPiA618rQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y0o34CsQGGktih5whWFI4lemQSOWMOqOBzmoWFdThdICvIwSX
	rY/SIZQH1jbOTS0/1iz17PFQZykhPNltcEWVKLFk46sTphiOxVXsH/ls9hufogyFXQ2NyIuaxDX
	DCAvW/MVOLQHnx7fYdM6/JZla9cA6R5rFd06uht6hPfEYHbMOrABkFUi0aQtJQl4=
X-Gm-Gg: AZFdTZcObK56SRI6OuV+ph3LElnY/fRv7OJOa9iEV8tDAqp/4Ou/ipxdWjoH2jQMzZK
	jSyYJvYXjHjdOEAQP73y+wHIK0AgEEoRnr1NAe9lzyk0NWHoTQ1afzyVCx16QJBjLyHjCyqb7cM
	74BtLrHI6iw5DF5aL6dC6fONhsBJNUIAEBgqYIHcLALhayZuSmLLovxUgfLVH5sw/bHH7Idie5b
	ZYgG0nfXiGgoFQ0uVLObtVVP8/SpIHLzOJBnmiPHGvBU7mWsRrIpXAL5JWPLRCwFVqRzYK3ljPF
	0DT2JpnWrEq8HpDgQOfGDwNxN8JutGLq/lXOz+7v8iA9Tp2PFuBFoQF8IIsFM+5ZD+PUaxEY9mX
	NwDbxrMg6PuCTITKA6NKLKWlcTnDTEVr/HXtIMDFU4SsqFIhF56diCtVzqLAnoyWt+HjC+EP+ya
	HKkLP0
X-Received: by 2002:a05:6102:54a1:b0:7c2:7a0:ae28 with SMTP id ada2fe7eead31-7d73966dae9mr25580373137.30.1796146558621;
        Tue, 01 Dec 2026 09:35:58 -0800 (PST)
X-Received: by 2002:a05:6102:54a1:b0:7c2:7a0:ae28 with SMTP id ada2fe7eead31-7d73966dae9mr25580328137.30.1796146558074;
        Tue, 01 Dec 2026 09:35:58 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:35:56 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Subject: [RFC PATCH v2 0/7] virtio-usb: add dual-role virtio USB driver
Date: Tue,  1 Dec 2026 18:35:29 +0100
Message-ID: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX1C/r9U8GYt9A
 fXseB8dxkfRBMuUBoqctYo0tgDmftfi1dvLqZgLKni4lOwYtQrAVQYUSliPVRv8+gj2Smg0ev7r
 bWiTkC5pQcjLx9nlnOrXmnECVfmdQcvZZT90jDWWB1QpMjj6wosZL563yDdaXHEwUyXkXVAWrfg
 1SdM5nfUpf9cygoDaMLppQAzVsqe4zyo6vZWohaZ02Z8wReqSVGElgC+f8TQ19IoZUgW43AanKq
 qrPrQx9DxI8M8rbzBUHIZOc/aOD01ua1YFVCk1NQJ6I0fWgn93oy5nAi/utkI/QDoz13aeGQYhS
 woTVE69F5kz/pasvYOgyPqPnj4RPP8ptOBe9NsD51LyYrC7LWDmEQ+wEpmUOYhg2Wq6JwLdq370
 Q82uNCkYUVp/PfbP7UfPsvDhAAxorFkAXU4WhHFspfJQsKqiSyUBaySYdBojtEVBAtnSRw4cwTu
 SqlMQbNEEaYYxGvI0Kw==
X-Proofpoint-ORIG-GUID: 4bfjiBiwBs9YaCbqdS6M2ALTwP08EWwn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX1B3VELUpViKT
 Dqi+JvaRaQWW6PaV7WXdMW+pc41E+/pQ9l4o4o5XLqGM/XUqMk7EMN20hHnvbbaH9vThPoPGFBD
 /QM5Ic+GOb99JdiqCuH+gLzCimboprc=
X-Proofpoint-GUID: 4bfjiBiwBs9YaCbqdS6M2ALTwP08EWwn
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f057f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=baISRJ5csSEsXvGxrioA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

This series adds a driver for the virtio USB device: a dual-role
paravirtualized USB controller. Each port of the device is either a
USB host controller port, backed by a per-port HS+SS usb_hcd pair, or
a USB device controller (UDC). Dual-role ports can switch between the
two roles at runtime, and the switch is exposed through the USB role
switch class. This is a device-driven role switch, not USB OTG:
there is no HNP/SRP, ID pin or OTG descriptor involved.

The device is described in the virtio-usb specification proposal,
currently at RFC v3 on virtio-comment:

  https://lore.kernel.org/virtio-comment/20260611130826.287372-1-vasilii.ianikeev@oss.qualcomm.com/T/

This series is an RFC because the specification is still under
review. The protocol header in patch 2 follows spec RFC v3.

The driver was tested against two device backends: a proprietary one
and one based on QEMU. The QEMU backend is currently under review and
will be sent upstream soon.

Series layout:

 - 1/7 syncs the device ID (49) from the virtio specification into
   virtio_ids.h. The driver does not build without it.
 - 2/7 adds the protocol header and the driver skeleton.
 - 3/7 and 4/7 add the host and the device role.
 - 5/7 adds the per-port role query, which is needed when the device
   offers both roles.
 - 6/7 adds runtime host/device role switching.
 - 7/7 lets the device supply a name prefix for a port's UDC.

Changes since v1:

 - Marked as RFC, since the specification is still under review.
 - Rebased onto v7.4-rc5. The virtio_ids.h patch is now part of the
   series (1/7).
 - Series restructured: v1 6/8 ("rework endpoint lifecycle to an
   async split-phase state machine") and v1 7/8 ("add SuperSpeed
   device-role support") are folded into the device role patch
   (4/7). The OTG patches are renamed to "per-port role query" (5/7)
   and "host/device role switch" (6/7).
 - checkpatch, sparse and kernel-doc cleanups throughout.

 [2/7] protocol header and skeleton
 - uapi enums converted to explicit #defines.
 - OTG naming replaced by role naming: VIRTIO_USB_VQ_ROLE_*,
   VIRTIO_USB_CMD_ROLE_GET/SET, struct virtio_usb_role_set carrying
   the target role, struct virtio_usb_role_info,
   VIRTIO_USB_EVT_ROLE_CHANGE.
 - Host port event field port_id renamed to port.
 - VIRTIO_USB_SPEED_WIRELESS dropped; VIRTIO_USB_USB_SPEED_SUPER
   renamed to VIRTIO_USB_SPEED_SUPER.
 - uapi header relicensed from BSD-3-Clause to GPL-2.0-or-later
   WITH Linux-syscall-note, like the rest of the driver.

 [3/7] host role
 - The cmd_timeout_ms module parameter is removed; the command
   timeout is the constant VIRTIO_USB_CMD_TIMEOUT_MS (1 s).
 - Each data submission gets a tag from a per-device 64-bit counter,
   and HOST_CANCEL refers to that tag instead of the URB address,
   which could match a reused allocation.
 - Fixed a race where dequeue ran before the URB was on the data
   virtqueue: the HOST_CANCEL matched nothing on the device, so the
   URB was never cancelled. Dequeue now only records the cancel, and
   enqueue sends it once the URB is queued.
 - skip_phy_initialization is now also set on the SuperSpeed HCD.

 [4/7] device role
 - Folds in v1 6/8: an explicit endpoint state machine, with
   workqueues and a pending request queue, so that the
   usb_ep_ops/usb_gadget_ops callbacks never sleep. No gadget core
   change is needed.
 - Folds in v1 7/8: max_speed is taken from the BIND event, EP0
   maxpacket is set for SS/SSP, and the SS endpoint companion
   descriptor is validated and sent with EP_ENABLE.
 - DEV_CANCEL uses a per-submission tag instead of the request
   address.
 - Fixed the same early-cancel race as on the host side. A stale
   cancel is dropped if the request has completed and been queued
   again.
 - ep_queue() on a halted endpoint returns the error without giving
   the request back, which avoids recursion with gadget drivers that
   resubmit from their completion handler.
 - Events with non-zero reserved padding are rejected.
 - UNBIND flushes the endpoint work before freeing the endpoints
   (use-after-free fix).

 [5/7] per-port role query (was: OTG role query)
 - otg.c/otg.h renamed to role_switch.c/role_switch.h, otg_* to
   virtio_usb_rsw_*, is_otg to is_dual_role.
 - The ROLE_* queues are created only when both roles are
   negotiated.

 [6/7] host/device role switch (was: OTG role-switching)
 - Role switches work in both directions from the guest. The role
   switch set callback sends ROLE_SET with the target role, then
   reads the role back with ROLE_GET and follows it, even if
   ROLE_SET failed. v1 could only request device-to-host,
   asynchronously, and carried no target role.
 - ROLE_CHANGE events and guest requests share one resync path,
   serialized by a per-port mutex.
 - Host port events that arrive before the HCD is installed are
   stored per port and replayed once it is. v1 dropped them.
 - On remove, the role switches are unregistered and the role event
   work is cancelled before the queues are stopped.
 - Probe runs the event workers once after setting started, so
   events delivered during probe are not lost.

 [7/7] UDC name prefix
 - No functional change.

v1: https://lore.kernel.org/all/20260924160907.145405-1-igor.skalkin@oss.qualcomm.com/

Aiswarya Cyriac (3):
  virtio-usb: add protocol header and skeleton dual-role driver
  virtio-usb: add host role (USB Host Controller) support
  virtio-usb: add device role (USB Device Controller) support

Igor Skalkin (4):
  uapi: virtio_ids: reserve ID for virtio USB device
  virtio-usb: add per-port role query support
  virtio-usb: add host/device role switch support
  virtio-usb: support a guest UDC name prefix from the bind event

 MAINTAINERS                          |   10 +
 drivers/usb/Kconfig                  |    2 +
 drivers/usb/Makefile                 |    1 +
 drivers/usb/virtio_usb/Kconfig       |   15 +
 drivers/usb/virtio_usb/Makefile      |    9 +
 drivers/usb/virtio_usb/controller.c  |  437 ++++++
 drivers/usb/virtio_usb/controller.h  |  185 +++
 drivers/usb/virtio_usb/device.c      | 2055 ++++++++++++++++++++++++++
 drivers/usb/virtio_usb/device.h      |  126 ++
 drivers/usb/virtio_usb/host.c        | 1555 +++++++++++++++++++
 drivers/usb/virtio_usb/host.h        |  244 +++
 drivers/usb/virtio_usb/role_switch.c |  502 +++++++
 drivers/usb/virtio_usb/role_switch.h |   40 +
 drivers/usb/virtio_usb/vq_common.c   |  747 ++++++++++
 drivers/usb/virtio_usb/vq_common.h   |  163 ++
 include/uapi/linux/virtio_ids.h      |    1 +
 include/uapi/linux/virtio_usb.h      |  321 ++++
 17 files changed, 6413 insertions(+)
 create mode 100644 drivers/usb/virtio_usb/Kconfig
 create mode 100644 drivers/usb/virtio_usb/Makefile
 create mode 100644 drivers/usb/virtio_usb/controller.c
 create mode 100644 drivers/usb/virtio_usb/controller.h
 create mode 100644 drivers/usb/virtio_usb/device.c
 create mode 100644 drivers/usb/virtio_usb/device.h
 create mode 100644 drivers/usb/virtio_usb/host.c
 create mode 100644 drivers/usb/virtio_usb/host.h
 create mode 100644 drivers/usb/virtio_usb/role_switch.c
 create mode 100644 drivers/usb/virtio_usb/role_switch.h
 create mode 100644 drivers/usb/virtio_usb/vq_common.c
 create mode 100644 drivers/usb/virtio_usb/vq_common.h
 create mode 100644 include/uapi/linux/virtio_usb.h


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.49.0

