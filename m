Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366758;
	b=kLZaHre8VkQ99wXcQG1FVZvylx7CNrAlWViqWmKtPUyJgUeMwrz5AtPR/HhivLLg5Ge9
	 htkMnIO1dvUbwQqt+sKeVPLLGSZBY2xRuOQE5i0sMf0+UAjjVeS55cZV1449PgHqwFQAG
	 OSRrQ9rzRhgoFyY8jlbCGtwfQgEbVoXN78VOS0ZqD5k29/moXwS3UvG81R/A+4xqc+1Ym
	 25aIPrIiOVTH7C4yBW5AfDs0PAUp6Ab0Oc3g9lXE7PjJz1fvsNENjxuwkJaJQIq5MS7bw
	 GIMi/mr4dhanTMu4yBsVzooqC5K53qyVHCrEWb04YrmTu+Uf7Dz/V+hCUY2IVl7NaSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366758;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-MAIL;
	bh=Nn++TlP0Rcds7hgPhSAA3Dp2J7bqxeQmpUGezYRl6VA=;
	b=aOtRXOJ5nBrHT/QhUggrODVCicp1RIn3NzhoTtma3HPewB1a5vSlFBvVg0dC1VbELWlo
	 JAq2sUEulJereqbsgxovrw22xkyk5MhmEyEzZzR3zAfVHW7NUqf54w7mcGgIMfBwnNNXD
	 BGF3p4IdttVEhJ5qEZz4Ys6dE6xrvNlhNSQ5pOAzFKGaBiONSsGGApSW0/G+XUhv6D8zo
	 HzdNQS4yN+/TZPo76gd1mlZf9W0jgG+edDMPcfsBoFDjXGo2Sq0PmTgiFmQCsXNn/aiNe
	 FaGO/RpVBRHgIz8xi2GQOQtcGhWacLWbeJ+izpo6JHTOgHR2ggTc32deUgosUNj1Ujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=lPn6rs1Q;
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBF0606A322;
	Fri,  4 Dec 2026 06:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBF0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=lPn6rs1Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=Nn++TlP0Rcds7hgPhSAA3Dp2J7bqxeQmpUGezYRl6VA=;
  b=lPn6rs1QMxQdww8nmQU0NcC8Zh/4I710E5nUvm56v23GHKnYDTY9cEmj
   28Cq1rSOgh+oqoG/xKf0Aw93ISnQPGphTrIcxsf+TEDa+LqfvT4uYzfqx
   i87xdkPrgWEHp63Y+bkQ32b4aFJK1l8pqh1Tib+2s5atwlAqbPWDiHjLw
   hnWzKDVg3ejeaCileeqwa6TT7/1pArKa8VUY0V+gV1gatTxxoDk6W0Jwz
   yeZ0HWnr2xgSShgkie5geLcneSoy8I/vWI+3plY4NaMHdzuEbldreQW50
   o3qPGOtE91GNZ6+scSBitQ8UDx5fCD2gYIk4UFghULTW82XTKo7VmKqZu
   w==;
X-CSE-ConnectionGUID: Sj/jjYPXTM+dXhghGa7+aQ==
X-CSE-MsgGUID: 9OjhfZNqTQi+t22ug3xkNg==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 04 Dec 2026 14:45:48 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6B46jiv6092244;
	Fri, 4 Dec 2026 14:45:44 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 2F2112D5D;
	Fri,  4 Dec 2026 14:45:44 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Subject: [PATCH v4 0/4] usb: typec: ucsi: Add IT527x/IT885x series support
Date: Fri, 04 Dec 2026 14:46:24 +0800
Message-Id: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQ6CMBAF0KuQri1ppy0FV97DuGhLkZoohELFE
 O5uwQ1G4maSn/nzZkLeds56dEwm1NngvGseMfBDgkytHleLXRkzAgIZKSjFg/EOu962ZZwC5Ii
 FzqXKqJJUaxTv2s5WblzN8+WT/aBv1vQLtDRq5/ume61PA116//xAMcGUm5xwqiot2CmuU9Pc0
 /6JlgcBtkS+R0AkpIay4EwaI+GHYBsC+B7BIqEkK0ApkstKfBHzPL8BHbbld0sBAAA=
X-Change-ID: 20260911-ucsi-itepd-it527x-5b87a61a71bb
To: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
        Yaode Fang <Yaode.Fang@ite.com.tw>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Amber Kao <ite_pd@ite.com.tw>,
        Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-MAIL:mse.ite.com.tw 6B46jiv6092244

This series extends the itepd UCSI driver with support for more ITE
Type-C PD controllers.

The IT527x series and the IT8855, IT8856 and IT8857 run the same UCSI
firmware codebase as the IT8851 and are software compatible with it, so
they are described as fallbacks to "ite,it8851". The IT8853, IT8856,
IT8857, IT5272 and IT5274 drive two Type-C connectors, the other
variants drive one.

This series applies on top of usb-testing, after commit c17a6730ae5a
("usb: typec: ucsi: itepd: Add DisplayPort alternate mode support").

Signed-off-by: Amber Kao <ite_pd@ite.com.tw>
---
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
Cc: linux-kernel@vger.kernel.org
Cc: Amber Kao <ite_pd@ite.com.tw>

---
Amber Kao (4):
      dt-bindings: usb: ite,it8851: Add IT527x and IT885x series support
      usb: typec: ucsi: itepd: Update descriptions for IT885x and IT527x series
      dt-bindings: usb: ite,it8851: Add Amber Kao as maintainer
      usb: typec: ucsi: itepd: Add Amber Kao as module author

 .../devicetree/bindings/usb/ite,it8851.yaml        | 34 +++++++++++++++++-----
 drivers/usb/typec/ucsi/Kconfig                     |  8 ++---
 drivers/usb/typec/ucsi/ucsi_itepd.c                |  3 +-
 3 files changed, 33 insertions(+), 12 deletions(-)
---
base-commit: 7018748a0ac67b08688dee4b26d226952346d38e
change-id: 20260911-ucsi-itepd-it527x-5b87a61a71bb

Best regards,
--  
Amber Kao <ite_pd@ite.com.tw>

