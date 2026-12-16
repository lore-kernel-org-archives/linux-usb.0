Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391029;
	b=weAryE73weJVvUVSwLDojggXW7r09NV18ggytapuII+fSaTVPpEF21OgAUA481PQCD6+
	 Vlgg4+4y4yrq3E6KiOrFYwB6rVJciEVGmsbhD53pf4MgZvMduRXY94WUcX37ddNKzL2SP
	 +mDb/YwAOjQunpECha8+N0A5rQNdRpiXRxfjTvXlco88zO85hGFX2jPckPTQZ70V1lWzv
	 VhcHsrG7IOjx6283gE+DrAtsHMrfLyQJpQqOxV0aIZ+4DDQSE28Zgjk0viofUiqcggLeA
	 6sHG3WVU3c4jUQFTBfPKO29ow747iIUpFPVfTr3D7AYKgDaXD73sgMz5q9sDYM1ciDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391029;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-MAIL;
	bh=F9oOHActAajxOySkZMgBlfld+pw4GYkaLDbW+VukxXo=;
	b=V1WKuutpwZhMT4IDQsh8jBbaBY4afXfRA7uQPFho5pJoC3a4fXdaNfJn6SDaJT3sDydX
	 0SBNkKHqtYJVos6AT4V/dpyx3MgbhavB1w12B2RxY6L/yVt8OD6XxXUqOweCsufKySjrv
	 8+1KOu8u3Q5CIi/B1u539Lbl/BhGZyMk9gvjdTRXcHVIBbrPgflZ+AWTq3GJVQWuenYZB
	 YLnKNcD1Hqa7d4jsRZZD61+Pw/hQKJ3ltwsu+FQR7xXEEGWTNfIaga42NV87JNQWYSOuK
	 7/mko8BYbX4cWX25JU6nF7dLGFLOsxhChf+a10JsR3Tr679f9jWZJSKVY18mAmyV+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=Her8lgll;
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E83606A33A;
	Wed, 16 Dec 2026 03:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E83606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=Her8lgll
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=F9oOHActAajxOySkZMgBlfld+pw4GYkaLDbW+VukxXo=;
  b=Her8lglliCQzLBBwBWrtKHzv9u1zcGX3FWEhLI9KouZD4LaVh2GD6qeV
   MntTvQgeRtW5NNDqB09FvEUnKlQ8loXkA0vlWQyqT6ZsYjjS4/SAHjNDF
   pGaP/oyL6If382llGVrwWqrwiW7A61w8PXypqlGNYtU6xDLXD8XiAt6oN
   P9GlU5Vu2rg7nx+WegndLUpFe6SY0AsHoItR0sO8M3bpHzHlgP0ESlQf7
   VUY5XHizN++pCMl7x956BoDWCgJm1Lumb0M3AnVk5S07w31mtsFsfKOkm
   czrURw5e2q8MKGPDKQrIgE/a2qKcYGdCqK+VDBIhRYrrBcb2ezi2KQ8lX
   Q==;
X-CSE-ConnectionGUID: 2vlfKoQuToipZ5qHJ1IK4Q==
X-CSE-MsgGUID: MNkFtZb7TC26n9qmDq8RgQ==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 16 Dec 2026 11:16:57 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6BG3GrBD011697;
	Wed, 16 Dec 2026 11:16:53 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 38DC72F11;
	Wed, 16 Dec 2026 11:16:52 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Subject: [PATCH v5 0/2] usb: typec: ucsi: Add IT527x/IT885x series support
Date: Wed, 16 Dec 2026 11:17:39 +0800
Message-Id: <20261216-ucsi-itepd-it527x-v5-0-e6f5b04d4556@ite.com.tw>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NwW7CMAwG4FdBOS8odhLccuI90A5O6o5MGkVN6
 ZhQ330pSIiJahdLv/z781Vl6ZNktV1dVS9jyqk7luDfVioe+PghOjUlKzS4MTWAPsecdBrk1JT
 pkS7ah4p4A0wQgip3p17adLmZ+/d7zufwKXGYoblxSHno+p/b0xHm3n/+CNpocLEyDrgN3u7Ke
 h27r/XwreYHIz4T1RKBhaCATe0sxUj4QtgnAt0SYQvBZGtkNhW1/oVwDwLQLBKuEIbZiaCNVJs
 /xDRNv6V7ayCOAQAA
X-Change-ID: 20260911-ucsi-itepd-it527x-5b87a61a71bb
To: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
        Yaode Fang <Yaode.Fang@ite.com.tw>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-MAIL:mse.ite.com.tw 6BG3GrBD011697

This series extends the itepd UCSI driver with support for more ITE
Type-C PD controllers.

The IT527x series and the IT8855, IT8856 and IT8857 run the same UCSI
firmware codebase as the IT8851 and are software compatible with it, so
they are described as fallbacks to "ite,it8851". The IT8853, IT8856,
IT8857, IT5272 and IT5274 drive two Type-C connectors, the other
variants drive one.

This series applies on top of usb-testing, after commit c17a6730ae5a
("usb: typec: ucsi: itepd: Add DisplayPort alternate mode support").

Signed-off-by: Amber Kao <amber.kao@ite.com.tw>
---
Changes in v5:
- Dropped the maintainer and module author patches.
- Use amber.kao@ite.com.tw as author address.
- Link to v4: https://patch.msgid.link/20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw

Changes in v4:
- Rebased onto usb-testing, on top of commit c17a6730ae5a.
- 1/4: picked up Rob's Reviewed-by from v2 (same diff minus the example
  changes).
- 2/4: keep the DisplayPort sentence in the Kconfig help text.
- 3/4, 4/4: new, add Amber Kao as binding maintainer and module author.
- Link to v3: https://patch.msgid.link/20260924-ucsi-itepd-it527x-v3-0-a7392aa087f5@ite.com.tw

Changes in v3:
- Drop DisplayPort alternate mode support, it will be sent separately.
- Move the Kconfig and MODULE_DESCRIPTION updates into a separate
  patch (Heikki).
- dt-bindings: restore the maintainers entry and drop the unrelated
  example changes
- Link to v2: https://patch.msgid.link/20260918-ucsi-itepd-it527x-v2-0-7b2d9437cc72@ite.com.tw

Changes in v2:
- dt-bindings: drop the second example, it only differs by the
  compatible string.
- dt-bindings: express the IT527x series, IT8853 and IT885[5-7] as
  fallbacks to "ite,it8851"; all parts run the same UCSI firmware
  codebase, so the driver needs no per-part handling.
- dt-bindings: add IT8855, IT8856 and IT8857.
- dt-bindings: move the variant description out of the 'compatible'
  property and shorten it.
- dt-bindings: fix indentation in the existing example.
- driver: drop the "ite,it5271" of_device_id entry, now covered by the
  fallback.
- driver: update MODULE_DESCRIPTION and the Kconfig prompt to cover the
  IT885x and IT527x series.
- Link to v1: https://patch.msgid.link/20260911-ucsi-itepd-it527x-v1-0-14c8041afb53@ite.com.tw

To: Amber Kao <amber.kao@ite.com.tw>
To: Jeson Yang <jeson.yang@ite.com.tw>
To: Yaode Fang <Yaode.Fang@ite.com.tw>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Amber Kao (2):
      dt-bindings: usb: ite,it8851: Add IT527x and IT885x series support
      usb: typec: ucsi: itepd: Update descriptions for IT885x and IT527x series

 .../devicetree/bindings/usb/ite,it8851.yaml        | 33 +++++++++++++++++-----
 drivers/usb/typec/ucsi/Kconfig                     |  8 +++---
 drivers/usb/typec/ucsi/ucsi_itepd.c                |  2 +-
 3 files changed, 31 insertions(+), 12 deletions(-)
---
base-commit: 07c25043b233834ee0c407f41875161f4fea1bb6
change-id: 20260911-ucsi-itepd-it527x-5b87a61a71bb

Best regards,
--  
Amber Kao <amber.kao@ite.com.tw>

