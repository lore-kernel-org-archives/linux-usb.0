Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721512;
	b=IvPkss+D/urmMHCHA70nAfyZ9UWCAlJEluX0tDccrmI53PdER8mCNbqtin5X8MiI7xym
	 KPk9m4BdlxFDr14YuUayKiwEAf8UG7y/YVPfmUSAdpFZv8Gq4gEO+Hpr6EbOfhApiNkRh
	 TgAnX7XQXIgfotrXM1StzXtnNpT+6BhOF+iQfZmofqSANHy74KQ2xQAlzXpF+cZLXZePn
	 3urhVkngOKe/QG46URPOysDSWt3iprwoqmdaPr8aKmAcjqI3eDAmvtav928MZ0xsuvgDj
	 FH9gdSqqT4clo/2LDQr/t54+hDfMVafHGq0Hk23ccrq+EkK377tCXgpQEiTPQq/uMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721512;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=PVCrlvMbLj2SwsOCFmFFB/C6kqhwJlqD9zR6e2wBCnk=;
	b=tDW42TWSdInFaDX7KBVQb9gfXlEfAaQKFRBUhaC0I/CoYGpW2m4wPL0/YCU+jDHNFoS+
	 vCIRKDhR/zKMxfzyDQX5ieTeXuR4vemwEkxady/12PkVPuwyd59KHn02LqmaNKELKfwJ4
	 lrriZ8TTT4h2LxkaLaN5C4ugWvIohvSr78n/Oixybl3oXqk2nsWr6dhKzb/6EHH4SU8/C
	 kocgHzG7Bpz+uDq7UekHXqYh0O2WKSuTxPmBXwyvoIihW+y9gXWi6yvtwwDyNEUEHISCF
	 OH0dhGgdFhRoSoYiV4yj0wUAb2BQKO7hja5pHI4nz0gWkwQQDNaKziaLy8lOc0bWq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=REPS3LkX;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7BF606A31D;
	Tue,  8 Dec 2026 09:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=REPS3LkX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=PVCrlvMbLj2SwsOCFmFFB/C6kqhwJlqD9zR6e2wBCnk=; b=REPS3LkXzwZok2creRZBdGe+Sq
	saO/TBg/I8V+GdG+j/qu9vYb9sGm+K23cJEzJ+6clO0pwSmvg5BbSW6AVyrPQ2nFvPTtnpe4+D8Vh
	JPXt5yFx5NQCfpSkP0MqrqL0JfuGr8t3TxdMVtAM83jAVqRq65QEDUQ+lAv73jtE6PCUGJ/7m50Bv
	NUByhSCOZ2q3qfKwM4pjZvd6OiHiVJidBBPU7OXROxUd5Wuouh7f6WT+Kp/kYvZrxgHN3j4wUGDyK
	uPSAm8gN8yYaDtS6e2wywLf3KFTnvb9NgvJP8qfs5eyJx4XbYoqPqwpYFoOr3Z8JEPLr4d/rUXSpL
	0rxEVGkA==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLB-000Eqp-2R;
	Tue, 08 Dec 2026 10:18:29 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLB-0002ld-0t;
	Tue, 08 Dec 2026 10:18:29 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>
Cc: Alexander Stein <alexander.stein@ew.tq-group.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 0/3] USB5734 support
Date: Tue,  8 Dec 2026 10:18:16 +0100
Message-ID: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Hi,

this series adds support for USB5734 which is almost identical to USB5744.
The feature FlexConnect is hardware-defined for now.
Also increase the reset time to 10µs as the minimum is 5µs.

Markus Niebel (3):
  dt-bindings: usb: microchip,usb5744: add support for USB5734 hub
  usb: misc: onboard_usb_dev: Add support for Microchip USB5734
  usb: misc: onboard_usb_dev: USB5734/USB5744: increase reset-us time

 Documentation/devicetree/bindings/usb/microchip,usb5744.yaml | 5 ++++-
 drivers/usb/misc/onboard_usb_dev.h                           | 4 +++-
 2 files changed, 7 insertions(+), 2 deletions(-)

-- 
2.55.0

