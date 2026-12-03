Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331063;
	b=jBKSDXX5vIaISftqyf+AkGJb/H3xlGZcfds1EUHLmHj/fJVPDBjDaxMlH4N/IFJy4yg0
	 toeR01H28zwmnpyYqQofyxgeIL38rE4p1aDRxuGLANMOrchir2blDer2fchAXYW1FQ6ji
	 2nbM+GuA2oKmhbFrbjRKpP2mA5BA1o+Qo3/u1FdOiW/2Guawj7xYT8F78CkPeQ81CS8L9
	 2SzdKXj6dblpRJHugzNbeYiTIA/guFERRYksL3/JnWzmuqHvadDm7SVTRKyV6OtzcSlpf
	 suGrbwsvTvSn6W2wE1eieoW11bAVXW+XDqw1N6YzaB+VKBUzxzNf/Zikx4xI3AhY/lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331063;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K64VLTQraQbcuewybqVctGUR6RgJmWv18NxVi6lA/L0=;
	b=pC1nAKSTJbGcKwdNCuYCImzaU3kzEkq19qFmuGG/sjbcFehkrOsbWYLcoiqqSsq0zQ6u
	 Rk1lMkFz9GzcYSO96lUV2LLqLgZvz9em+/daNkDGcy+wSwZX5PSZe/j3bcrZr+9BXMXOm
	 0V1QKEx2tvvBGb/mhiw2Y/dKCdDeB8kC4CJ4zwKvJVZ/t4ESv63RZFxyAP91XpfUcLy59
	 /Z9LGGhEX0BiiEIRmR7SV/JyVnkVxYSeR/ic7o+WKvTzbagDEVhTUsqxmy0aFp/M9CpL0
	 ZDGzXxrt3D6Bj3fg03GfXCDPPozRIuzoPykYiKwOBfE+vd0l9FTfs2KnpYWGHGUzGuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rps+MKda;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A2F606A322;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rps+MKda
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331063;
	b=oQkHMAWG97DTMMdkB6qUK/0zOuEfnLFLSoFIzKcz+SIUZY/3PjvOEhbZKgbq/PvFtMye
	 tOBDUPpScvPq9yj1KaNT6j0cqFmuakGgLPEiyaJMYHeVE+F1YNEUv4hd3EwbjyVQn7GeZ
	 lqk49dapdvQ2o9JbFi1pUoGDOsjBYotTsY2rKP2oKFtftZvVp+DWRkXDL+iUQguKNUaN8
	 Rmqp4MR8CiQe0H+/eUOdcwstXX8zf8loF4SeBr5FiqLbvv0188Mb1fAG1jKhD0QcEU701
	 70NcsMB8QtFBNLJSRbs9REtWbOHXOTm+EFOewegjm3QTDytRDYMg6FVQHdke3iFtVAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331063;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K64VLTQraQbcuewybqVctGUR6RgJmWv18NxVi6lA/L0=;
	b=ny1wZARj8QIipSOT432o3+IbKbRm3rSybXpUDwuSRZce8YgYDZh8+uF5waK3dD5ULaYm
	 W6r+p9wzru2u6C7TD0ow2TeLUPNhKyIOcGFkkdH0Fv84ChcdjYBHdQoFjpDiSDnYsAOfi
	 Whi6TL5yivmsJwuhOHp+v3OCzml2qnlm53h/PvhCrnlPmg0f4nHdl5TXv+HscdZwROhsF
	 JNWhOVwIpCIo5JCQJ1JU2aQZo9M/lmKzFOyrGZg5ZFeP4M+AK5HBVHckTvvPCHAOTnMEE
	 5Hebwh4kSmRos1kaeUhssaUoifAUS0+84/qF0i1tIWI2fg8GM3NldkA6cn4Mhp5AY8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C62CF1F000CE;
	Thu,  3 Dec 2026 20:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331063;
	bh=K64VLTQraQbcuewybqVctGUR6RgJmWv18NxVi6lA/L0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Rps+MKda8FXy37INMsN2uYluPHZM2VZ8LjE2YWHesEJghWdi9Tz6fGHFnV05ozQdX
	 mNqH0g5DOEgm19ExFARbvX8LlFBXSgoKKVfs4dldSmnCSsFtmcHOmjF2LgMrn4Hzac
	 vL5Vv/mw09p9OwvpYFnUSrdJ4pRe9qhfesSCeMkCgX+rBvGHaw8wNim/BA94JpP7mK
	 3vwIti4cmUS140v/nXZKUP9kS0ibFVNgRKSXS4avyZqqMLmOjfo7BDk9MFS5MvOMn0
	 b0CrBlWHSg6+LYCQMkyHowUmTRci+dAYHXD3Heeh38sTexu9Q30Bp2SyTrv8X/p1OP
	 zuuqv2eHIA3rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 553164FAFA;
	Thu,  3 Dec 2026 20:51:02 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/4] Fix the USB hub description on Kobol Helios64
Date: Thu, 03 Dec 2026 20:50:58 +0000
Message-Id: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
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
X-B4-Tracking: v=1; b=H4sIADLWEWsC/x3MSwqAMAwA0atI1gba+kG9irioNtpAUWlUBPHuF
 pdvMfOAUGQS6LIHIl0svK0JOs9g8nZdCNklg1Gm1kYV6OsSTxlxtmc4MJATpMqN1BSubSsLKdw
 jzXz/03543w8J5I7uZAAAAA==
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1305; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=AsYo/g3/4l8CHMmMXvPybZwgXT8oKTv3TKA7j6xgh4c=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmC14yvTEvSkLgUfnDp0bhYCYFVWk05akG39rIYXxO/t
 rlw2p6nHaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAi6/YxMlx0nSISZhO40vjf
 gQUJoQl3ulat8swS+Sgpp1GprrBpMgPDH94yoTrDCVvdwleXPI/P2Xj+QU9pRO+a/wHSS36sfOG
 cwAQA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv

The Helios64 board file gives the USB 2.0 half of the VL815 hub the ID
of its SuperSpeed half, describes the RTL8156 adapter under the USB 2.0
half only, and describes the USB-A connectors as child nodes, which the
USB core has taken for hard-wired devices since v6.9.

Patches 1 and 2 extend the vl817 binding; patch 3 needs them only for
dtbs_check. VL815 gets no onboard_usb_dev entry: the board has no reset
GPIO and keeps the hub supply on. Patch 4 is independent.

Tested on Helios64 with v7.4-rc5: both hubs and the adapter get their
nodes, ports 1-3 of both hubs report hotplug, port 4 hard-wired, and the
fault LED blinks on panic.

---
Igor Velkov (4):
      dt-bindings: usb: vialab,vl817: Use usb-hub.yaml
      dt-bindings: usb: vialab,vl817: Add VL815
      arm64: dts: rockchip: Fix the USB hub description on Kobol Helios64
      arm64: dts: rockchip: Make the fault LED the panic indicator on Kobol Helios64

 .../devicetree/bindings/usb/vialab,vl817.yaml      |  25 ++-
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    | 172 +++++++++++++++++++--
 2 files changed, 179 insertions(+), 18 deletions(-)
---
base-commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7
change-id: 20261203-h64-usb-fault-leds-e5dbe83d995a

Best regards,
-- 
Igor Velkov <iav@iav.lv>


