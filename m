Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216129;
	b=Wp+Jsp6vSKPDJpJxcG97sb3p/32qyyHD2DFSp73EikWfQCarzvAHDaRyTayZyWuNPYi2
	 Vo1fF4sv8pvD3iYYsbmf46X3NacKMPBbyhnkIo8yNWV7TStzFRwByTQ0ZHCFhxH+IB9/v
	 4qkCF1hLMx6bSYgDEtaJxUEVq7+fypmUWHuf5s2YIunY8SuzwArjigMdBNGkGZx4rtjiQ
	 Mg0GCW+pCBTWjDEwqZH36wuheO6Sit8jtfC1iK4pVbliwHVzuTybjSApq1k085cDrOy8L
	 /23PwlzppZdeM0brS7xWPgxlChmtYojAIlkAbnRVue8KqZPtb3beRpGVQx7qfThAV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216129;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3QUTgtkf26Hk4Bfg5h2d2t6pGydqr0aoIhK0Cqapg9A=;
	b=uoB0UbPI2lXxPDAA8agGqedlv4zGJET4sVqrBA3sX/l/1+Fg6tCOilfVdahCPPeVH618
	 W96Ggo6rwnOeD/89F4SRWBZx8WMaH23T8u9n7cOpe3nVYAyBM1Elwa277yANANy/1SJNh
	 bqGWHPzayx7uyOykmwEoL1O2qAmbN6wQrKq8boPy4r3T0+T2Qe3NoV1TLZKoCL8BWdMz5
	 ceOrkH8+RLmwsgbkB3TkidWX2ZIpGev8w8bjJv/tRR14KWjlWiaz/WAde/xNl1w+j+mi2
	 C0Eki6g7BKP+kzFwp/Y2zijw0Ra+9LFHt3zuT9T/9B0UfoTcdZ7MYJg/nKD3YqyDQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mG0iANlj;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A07606A31A;
	Wed,  2 Dec 2026 12:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mG0iANlj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796216127;
	bh=zvx4TJhpbg1ufKNLQdMIsJALYvajZmHBrtk/VrozbQw=;
	h=From:Subject:Date:To:Cc:From;
	b=mG0iANljQt9NCUB1dUuS3vgB/ZMOh333/fhSiFlMN8gqcBv3uc624uEw98D914Oix
	 FThmVtQXEEgxpMd15Q6+SvdVTeCXR03K91SWpGs/A5/1S5VUTLB3hnpAcN/a8+R9Jp
	 Z+bzUYL/C8C3IKcR6NgvVJk9rcKWojvzAJNe3RnHIviCCJ/EwzqplKw0eId77ON8zk
	 +MpI5HIlcnhKdwrJGzPmPWsyNIy2RcczpRQsRQHuPh4VtL6tNjt0eB3XcPmpWuPjwK
	 DUmRmHqcVWH5fQGXa1PP5Vp7Llqpfs2KVVaWZS5+xYzhyvrZgerTtg0QB6BGT6oONC
	 2TpnAaaGigPWQ==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 76D0C17E0183;
	Wed, 02 Dec 2026 13:55:26 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Subject: [PATCH 0/3] Add USB support for Mediatek MT8189 SoC
Date: Wed, 02 Dec 2026 13:55:05 +0100
Message-Id: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNywqDMBBFfyXMugNJrDb6K8VFNNM2izyaRxHEf
 2/Q5Tlwz90hU7KUYWI7JPrZbINvIG4M1o/2b0JrGoPkchCi4+iKEmpEbQzWvGCuMYZUUEvV6b6
 /i8cwQhvHRC+7neHnfHGib239cklYdCZcg3O2TMzTVvD8kFzAfBx/YXa8fpkAAAA=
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
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 Mingjin Ge <mingjin.ge@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796216126; l=2726;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=zvx4TJhpbg1ufKNLQdMIsJALYvajZmHBrtk/VrozbQw=;
 b=kSeyoLbI/ZwKnDFK2l686yll+owXJKCKoSzSqCLmGoegsy+EolPI3LECvWxAc66yjVvRjdG0t
 t+j/5Mi8XYGDu1ekdTUU+suTW8F+/p0l1yX6sAxBQnKixCcvlAlR1sp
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
next-20261201) on the Mediatek Genio 720-EVK (MT8391) and 520-EVK
(MT8371) boards.

[1]: https://lore.kernel.org/linux-mediatek/20251203013521.2038888-1-mingjin.ge@mediatek.com/
[2]: https://lore.kernel.org/linux-mediatek/a709ada6-eb68-4609-ae8c-b3bb8bcf01ae@collabora.com/
[3]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml?h=next-20261130#n172

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
Louis-Alexis Eyraud (2):
      dt-bindings: usb: mtu3: Add support for MT8189 SoC
      usb: mtu3: add MT8189 remote wakeup support

Mingjin Ge (1):
      usb: xhci-mtk: add MT8189 remote wakeup support

 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml |  4 +++-
 drivers/usb/host/xhci-mtk.c                              | 10 ++++++++++
 drivers/usb/mtu3/mtu3_host.c                             | 10 ++++++++++
 3 files changed, 23 insertions(+), 1 deletion(-)
---
base-commit: 7de7fb8ebb0c9ebc7ad6677974d715ee630496ea
change-id: 20261130-mt8189-add-usb-support-a283a5541769

Best regards,
-- 
Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

