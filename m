Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897107;
	b=U1sBzx2ABZcZsHwzUrqaZ20Z0K9xTRgbQLPRCGg3SKWUe5RyifM2yaLR+tVcLfi+ZM0U
	 ucLEmapI9YvQeQ8xUxxZJENqJobdU2fLsV+p2cBnpx7DFq7/OylzsvcuH0VvL+Y99rT/6
	 LNWVoUqwlm2u/QB7uJmvARkov3MZA5MglwT4YasBfQabaIa1cSd9tEXag8EIOStDY3V2z
	 bvjusIHhr800jAsrrXHrBYGK5vio3Va5UiD8xOcfz2B4oxw6GHUDZeWTPASL5q/w72EYq
	 o9t5yoa/t4P4Ws8MU94zsyBA+Ktg18wWBnod1T1Pznw/D4e6XZw7OZhws26YuR4Zo2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897107;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U864SGbGgS3BynghaGrSMZfO9Dg+vjm6vnmqdPSbZG8=;
	b=So8mfcCEluceo3ainsnhwQqbA91mVDTMt5johXDuhGrw41+M2D8eRlyAbB4obrHTi6IW
	 7Y8Zgq/WS7UVRt36PZvgkkyi8kRvIYRX+YtDkM9/L0w7GP2yWXb9zvNrKywKhlHOw5b0g
	 IKTmfkNKJ1OYsua5Db+pT1N/tRBh6uo2BGesaqpbvKdXi3A+e3xTA7bOgnRGFKBSlFE5L
	 bZ5HLhDP72pW7jHlRQdO/9zvtD8EIORmtnOFzKbuB3Gh+BWob0OhC9Ly7YuPvRMf+fpxM
	 L98hiw4d3WusV20oMrjqFqgt6/Ot3JKbgp5vPeVFJamED05AF1NB2B5FURoIbSeYCRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="Dmzjyp6/";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC62C606A31D;
	Thu, 10 Dec 2026 10:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC62C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Dmzjyp6/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897104;
	bh=l/mpNZge13Z9LywUJE8ZQYn5WF+JEuWhXNKz04wW6fM=;
	h=From:Subject:Date:To:Cc:From;
	b=Dmzjyp6/L3diHGXwLx0Dig+3g3RIYFGcq2LzPhZ9vFT+mYkQLqfZmaMZHIiTHxCmE
	 WS2oRe4cPMROZA99QN58lEURMfZEASPvKEJcCCJ2Sed276avGRRKL/n2ym5yrWHvfd
	 Q/to2EQExpHbGa1xZFWEiaQTbGkeEgPoDbz+fqJOzY09hPNagnwEeRmHuqrndTkI+2
	 +F0Mf/adafI/EfGjFFX24lZlYn5IuvaQOe2135gJ/1gx5WMfECLkTMyKuMvcoED/cd
	 ZfQyDpxK5aIZj5QLMflpL6anJJdP9oLgmLMCdpDyay+6KR26t7eFLwHOShgPwM0zkb
	 6opmC43KbzW4A==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3E31C17E0223;
	Thu, 10 Dec 2026 11:05:03 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Subject: [PATCH v3 0/4] Add USB support for Mediatek MT8189 SoC
Date: Thu, 10 Dec 2026 11:03:48 +0100
Message-Id: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwa6CMBBFf4V07by0Ayhl5X8YF0MZtYlQbAvRG
 P799dW3MCYu70zOufcpAnvLQbTFU3hebLBuTKHcFMJcaDwz2D5lgRK3SpUShtioRgP1PcyhgzB
 Pk/MRCJuS6rpSu60WCZ48n+w9iw/HV/Z8m5M/vo6io8Bg3DDY2BYj3yPkDpRa/AEXG6LzjzxsU
 Zn4/+O3DYsCCfWu0tShZNNUe+OuV+qcp59UlLULvqvKrypMKi1RmfrESMZ8qtZ1/QU5UO1bPAE
 AAA==
X-Change-ID: 20261130-mt8189-add-usb-support-a283a5541769
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 Mingjin Ge <mingjin.ge@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=3439;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=l/mpNZge13Z9LywUJE8ZQYn5WF+JEuWhXNKz04wW6fM=;
 b=FVuLM5eQU7yzappLXrfFCdCYYJbhJ42NazYX4jiRZMuhnxbrcVQ3cVpvFnQqL9TEIfe5kVoq0
 irf4L+goM2rDLHbb3745+nRjYdg361l6XeK6mkmkssxJEUSu17L/2gf
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

This patch series adds the USB support for Mediatek MT8189 SoC and its
variants (MT8371 and MT8391).

The MT8189 SoC has five USB controllers, with different
capabilities:
- 0: Supports USB 3.2 Gen1 and USB 2.0 dual role capability
- 1: Supports USB 2.0 host only capability
- 2: Supports USB 2.0 host only capability
- 3: Supports USB 3.2 Gen1 host only and USB 2.0 host only capability
- 4: Supports USB 2.0 host only capability
Only the first controller (0) is behind the Mediatek USB3 DRD
Controller (MTU3).

The series is a continuation of a previous one ([1]) that was never
completed. The review [2] points several required fixes but no new
revision was sent on mailing lists. Though, the MT8189 compatible
was added later to the Mediatek xHCI bindings as a patch by
23bba7f33bb1 ("dt-bindings: usb: Support MediaTek MT8189 xhci")
but the remote wakeup support changes in the xhci-mtk driver were
not submitted.

About the differences with [1], the original patch was rebased on
current linux-next tree. Its title and description were reworded
and the SSUSB_UWK_V1_10 definition value was modified so its matches
mediatek,syscon-wakeup parameter value defined for MT8189 in the
Mediatek xHCI bindings ([3]).
Since only one controller of the five is behind MTU3 controller, 
as stated in review [2], new patches were added to add the MT8189
comptible and the remote wakeup support for MT8189 in the MTU3 bindings
and driver.

The series been tested with a kernel based on linux-next tree (tag:
next-20261209) on the Mediatek Genio 720-EVK (MT8391) and 520-EVK
(MT8371) boards.

[1]: https://lore.kernel.org/linux-mediatek/20251203013521.2038888-1-mingjin.ge@mediatek.com/
[2]: https://lore.kernel.org/linux-mediatek/a709ada6-eb68-4609-ae8c-b3bb8bcf01ae@collabora.com/
[3]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml?h=next-20261130#n172

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
Changes in v3:
- Rebased onto next-20261209
- Split the indentation issue fix in a separate patch (1), so it appears
  explicitly in the series and with a Fixes tag (K. Kozlowski, Sashiko)
- Link to v2: https://lore.kernel.org/r/20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com

Changes in v2:
- Rebased onto next-20261202
- Fixed in patch 1 the two issues detected by Sashiko for the
  "mediatek,syscon-wakeup" parameter:
    - new MT8189 value description
    - preexisting enum indentation issue
- Link to v1: https://lore.kernel.org/r/20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com

---
Louis-Alexis Eyraud (3):
      dt-bindings: usb: mtu3: fix mediatek,syscon-wakeup enum indentation
      dt-bindings: usb: mtu3: add support for MT8189 SoC
      usb: mtu3: add MT8189 remote wakeup support

Mingjin Ge (1):
      usb: xhci-mtk: add MT8189 remote wakeup support

 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml |  4 +++-
 drivers/usb/host/xhci-mtk.c                              | 10 ++++++++++
 drivers/usb/mtu3/mtu3_host.c                             | 10 ++++++++++
 3 files changed, 23 insertions(+), 1 deletion(-)
---
base-commit: 0e01c5826b375c5eb9268316519dc8a052d78556
change-id: 20261130-mt8189-add-usb-support-a283a5541769

Best regards,
-- 
Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

