Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331064;
	b=pSZ87x63tpUrlVJTcP++fX2JZyFZaOg4L2hMTQTl36RTB64CmlFcAN+Uc69DKJJc8L+o
	 7+2X4XRQQ9I/4i0h4py0668vf6z7rE8m+3g1gFNJBOczl6Ba8Bcw3PdkpkIqMIKKGtBhY
	 1rPKDPBG8DLfttCyM+qKi7rG2I2MoknYT5cDCe7AZ+sfK70KU4JBpZZoPVDuV9uNqQvxb
	 Cf2rCs1Vu5Woa3lxJ74RQ0L/dJCJBdo+7BiQl4zGMKV/jM94HVpwbqp/4NfRYUzeKRgvW
	 S1B6Wih9Y2oSb6hEdANQ2Ns2sWWnKd0ikhVkCNJSMFQfIHtYMAFF0x/IjUWZouBVCLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331064;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kc/nCNEIJGVftZDzXH20JUbuA92lvoZB3uBc3vh26zw=;
	b=Vl+whkAeOfFOXKzeBXd41wFgq97ZznROGRPg91NSI5rciG7YBlNlOrLx1og4rF2edhs/
	 7Kq2XJuKIJ9jyN/kE3Y4WhaA3j0O2ra/Zt+//4ml2fToxKtWHIHBkd719GSh5QIX3ce77
	 kZeplmpl1XuxiuGHbNhduK0qcmtsqpWVH6ZCbTl84u6oAe08qvpEeZPTa+UZctXB7Krzv
	 sL5T6qcfKBXJy9Ztgp/8jUjxaqzcSBJDyRMa2Sm5xieLttDTcKKcZYmQU91hZH5ttiyT/
	 I+XQzFjEwuXopFZhYkbOvsXJ97jrOQkWybovPLX7ay7gIgb/XctcqH+rHyYgy86fNwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M21OKMwh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177BA606A337;
	Thu,  3 Dec 2026 20:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M21OKMwh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331063;
	b=XcjAtdQ4821w+398jQ/VFDI8Ee86SVeqRWCflmWjq+5lAWxI3XrA5LYobHQ2V3sbnhkc
	 sjTku1gQtAraBtT/Mt3SU1T7p63SrHNOP8MlaN3NMyWxdcn+fIgvWR05Q7EASfbRMQ6Z4
	 b2GW+CRkFtD8Z7OwymMsU3JOOhxOjaXaZOD9VZGNej3Qax7NVZbQGsZfqLEeIKUDWtTYj
	 SmJo668kt+sFOmcyP+zWwQVGVS1VHO6DYjuQZMNlKKoSIkRg+t8d7XTJn4xf21Z5cb6nU
	 jHx6K7mYC8IS0Milt4wGUUhkV90qmE13SbKe3Z+A4ibJda3WY/rKqJyUNieIf3NZMSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331063;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kc/nCNEIJGVftZDzXH20JUbuA92lvoZB3uBc3vh26zw=;
	b=KydWKYSBUo4xND1xAPxjY46rwZ4Nm6uPeQPIDEviLDe2UXHK+HtDzFfXvyi8i59hfHC8
	 gumE+XScEJEUJvs8xu+GWlREaxwTw82n/5pxSXoaXtoIJy3Cs8GQ6jzgogl2FHgXgOowN
	 hgh8JhsvZpcBj89VEKtahUspXVYqYW2RxDO3nqHHjJNMK+hfOJYsryzMw9Gd8puVNhdPW
	 j1GvK7t+SQYvabPsMOcIow6VXK0XbqdluGH4dXCxviJxMd1Sr2U6T/L+DYwMVD60EYiwy
	 AX/z8J5zDjFSsT9vDsRSgFlJxRV/0BoZIqwppLcxpH0RaRI+HnN9GYKbp9zAoEeldzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EEAD1F000C2;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331063;
	bh=kc/nCNEIJGVftZDzXH20JUbuA92lvoZB3uBc3vh26zw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M21OKMwhanp19XZwByuQBHyQIGAQYzcecpY/PQ68tBEd89jBcgE1b7LNW/LKktoE9
	 7aC4Sq32Yrxl80r0/R970hW9P2G81PftpPkhXx3h+ZRqcGp01sFJL7XUdjoIDz/1YR
	 A8EQRf9I0YALlgEuLKWII7sN1j2Yl0jB6ijKXzRM2kV/3pAKaIfoHXWKDGr3rtvqzr
	 V8ySL84tPnacxo3GelP4K1V1xPU9smCGY4wh/+SQGkGmxDwqBoTnp1rxcTyO6cSeaS
	 ZcoTxNXU6SFlBuL6kTwZbaObcN1eHTX8VFW8RKCB+3AvP0MDrP0nSl0Pndw8LFQYvd
	 fDGH4/RNpLrbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E36DE4FAFE;
	Thu,  3 Dec 2026 20:51:02 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 03 Dec 2026 20:51:00 +0000
Subject: [PATCH 2/4] dt-bindings: usb: vialab,vl817: Add VL815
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
Message-Id: <20261203-h64-usb-fault-leds-v1-2-8d2ff6b6c742@iav.lv>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
In-Reply-To: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=HfwoPN4GPvpUIecZgmIIUL/khvOwK4mavg6exRvEwFM=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmC10y2ssxYdGqP5u1i7QKb7Pl2bq/3aoT15O2a/M/Va
 XnoG6mNHaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAi6zkY/vsynbBW/rDmUvS8
 2cw79j43Dz3+es+HjMhOr2tbsu68irNnZHgu5fj9TNaG+izODdP9be0LmRbrzKlftrD8U0nXdfE
 96zkA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

VL815 is a 4-port 5 Gbit/s USB hub, used on the Kobol Helios64. Like
VL817, it shows up as two hubs: a USB 2.0 hub with ID 2109:2815 and a
SuperSpeed hub with ID 2109:0815.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
index 01c4acb810ab..cd48ba03edb0 100644
--- a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
+++ b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/usb/vialab,vl817.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Via labs VL817 USB 3.1 hub controller
+title: Via labs VL815 and VL817 USB hub controllers
 
 maintainers:
   - Anand Moon <linux.amoon@gmail.com>
@@ -15,7 +15,9 @@ allOf:
 properties:
   compatible:
     enum:
+      - usb2109,2815
       - usb2109,2817
+      - usb2109,815
       - usb2109,817
 
   reg: true

-- 
2.43.0


