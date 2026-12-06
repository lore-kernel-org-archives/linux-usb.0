Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523835;
	b=fH08V+yDSG2B+PqsqyHkJDyis8ujNx6bDnUhkqdZggdBUc82fOnbvQq9VpSwS5Hrx0lW
	 ny7+3JOlA8S6jcis0qY2VY0tMqXmbH5aTGRRPC1JkryQNWEqoCz/xD601YRV7IYZskXK7
	 DHPCxhV42JIADRBONwHdL7RV50pjZsUTx3ra7KH//I6FbDMLhbiSnSB8LaUmr8yZshkIr
	 QlKxwS5+WgHW/lo146LGtD8zqn+YiUbXA3p6uARVnz/bK09p6JqiWF0y5kussHAovD8JT
	 UaKStQwoZqLsmzNr+P8xgSW1Se9NUXZ1HhHOuhCkisve9zihsBsoqaEykFNkMdWr9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9oB9i/1vIXgnZwuFWR1IHm6XLWmycJ+gP5xAVPkkns8=;
	b=ui6yizhI7KCR1is49pafkee4LlWX9KOp+ZyLuSm4/GU6eaxuZ4VNQwsTh8VQF/6DKdP1
	 C3t5cWpMv5ZphKplk4vc/Y2CHi1En31rtWtsXRiVgI6m+y7WCbJgXyGA7hjumfSK98hSB
	 Y6w3sJgJ8rEVK1QcKXPjybJ42ddaAUoWYicFT5WkrL9QtN1QPvCuTA2Zxefjse6UWKjRn
	 WZCExanDzYDU05u87hbZWZWvGMhqL4x+cj49wi2AzzlPj/T4wkmgMCKc4V0X4bJUWD+VH
	 HJb8vyx+I460kDWijV1v8s9uDQR+Cmm+bA7iqB6N3odvBwlei665AkLVTI2zgCOKeyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT+HT5+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957B5606A31F;
	Sun,  6 Dec 2026 02:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT+HT5+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A7A1F0092B;
	Sun,  6 Dec 2026 02:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796523835;
	bh=9oB9i/1vIXgnZwuFWR1IHm6XLWmycJ+gP5xAVPkkns8=;
	h=From:To:Cc:Subject:Date;
	b=CT+HT5+t3ZV08Av3n4oXDf6LjS4Wy8EOLvX2r5YYpJImHNV8BIyZIwNkxhCPSxO78
	 uVzmaVaaD4EZnObv0jded3aIzjIBurFle6GupXh6G5EQwedb8cvoEw6C2uF+apAlJY
	 DuYblYbg3B1WujyBPO5f0iOqitOt21ShX5BDkiPJJTmitt+tZt1/SQPve7pg0w4tDh
	 G53JpQJihKJrNgLyb1X8hTL2PqE3CK8AM+nia/cwWZcK76AMRqEd5/NqAQIdScxkmw
	 LIgD5Y5jwOrYOX6PbSDEjSP05GfAGOwv1Pme6Nxhm4qrv7AfM01wAo7xuGnBLhlzC6
	 a1TCmn2RdsVtg==
From: Peter Chen <peter.chen@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pawel Laszczak <pawell@cadence.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peter Chen <peter.chen@kernel.org>
Subject: [PATCH] MAINTAINERS: Move myself to reviewer for Cadence USB3 DRD driver
Date: Sat,  5 Dec 2026 18:23:53 -0800
Message-ID: <20261206022353.2969462-1-peter.chen@kernel.org>
X-Mailer: git-send-email 2.43.0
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

Pawel Laszczak from Cadence maintains the Cadence USB3 DRD IP driver.
Move me from maintainer to reviewer.

Also remove the T: entry. My git tree is no longer kept up to date, and
Cadence USB patches will go through the USB tree.

The CADENCE USB3 DRD IP DRIVER and CADENCE USBSSP DRD IP DRIVER entries
both cover drivers/usb/cdns3/ and have the same maintainer and mailing
list. They are only split by X: exclusions. Merge them into one entry,
which also adds the reviewers for the cdnsp driver.

Signed-off-by: Peter Chen <peter.chen@kernel.org>
---
 MAINTAINERS | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5383f1070c81..a01fd659fa1f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5936,15 +5936,13 @@ F:	Documentation/devicetree/bindings/mtd/cdns,hp-nfc.yaml
 F:	drivers/mtd/nand/raw/cadence-nand-controller.c
 
 CADENCE USB3 DRD IP DRIVER
-M:	Peter Chen <peter.chen@kernel.org>
 M:	Pawel Laszczak <pawell@cadence.com>
+R:	Peter Chen <peter.chen@kernel.org>
 R:	Roger Quadros <rogerq@kernel.org>
 L:	linux-usb@vger.kernel.org
 S:	Maintained
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/peter.chen/usb.git
 F:	Documentation/devicetree/bindings/usb/cdns,usb3.yaml
 F:	drivers/usb/cdns3/
-X:	drivers/usb/cdns3/cdnsp*
 
 CADENCE USBHS DRIVER
 M:	Pawel Laszczak <pawell@cadence.com>
@@ -5952,14 +5950,6 @@ L:	linux-usb@vger.kernel.org
 S:	Maintained
 F:	drivers/usb/gadget/udc/cdns2
 
-CADENCE USBSSP DRD IP DRIVER
-M:	Pawel Laszczak <pawell@cadence.com>
-L:	linux-usb@vger.kernel.org
-S:	Maintained
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/peter.chen/usb.git
-F:	drivers/usb/cdns3/
-X:	drivers/usb/cdns3/cdns3*
-
 CADET FM/AM RADIO RECEIVER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
 L:	linux-media@vger.kernel.org
-- 
2.43.0

