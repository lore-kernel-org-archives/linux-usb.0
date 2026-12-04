Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352793;
	b=eVC1Q5hlA16CeXzN6+7IKybYh1Oq2oDzzm3PiCGOYobDk9hnJBpZSxftE7ma7tqfxGId
	 /7YlRIvS4TRsFZoRp31Bt4POIg3mbttdoaxmWxMnRyUuRPiuBEjAfnSvCpONbPuvf4kci
	 Pnb+x8eQcXWb9z/EiUj1jXrOoVlY8eBswsJtJYPk5+kollHAquDqmCs93qhjir3A5c39+
	 9PpvxS+y4EWQdXOMPthmssWXQ3DxNqhJu6QLeygxqb4WT+kojANtJyJduHLIDNoUzmntG
	 GmvwJRCaJJP/5or1i5XNsL7vbA/IsyTEhGFytuwgVm1Qr4D4uwQ+FRIGTGmKPubFD6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9dcVPTZXE2a7NYqmsLJf8ls+t3rIVvkFqOogJ8NtyC0=;
	b=vav9q/HasFAvX1St1Fh7pFfnJWEAqT4N67OSgz6s1Yvl4LC7pWdp37OPfnEcoJ4PdBli
	 Mhe9K2RtkmZ399qgpJf8WIwGVSKXiPCqeTZDTD7ExHhfTMKIigtcZZciuA3DZr+WUNyjL
	 h2Ze7V6LbnMEVCQ3Eo0jbiQVWWYqgNAM5JcdRVzOzyoxp+/ksvcqKcOrKP+IIzHB4SPya
	 6POaTNWpx64A/j14FU7ONyts3gDADUDvuZNyrJa+g+9U4RZoisiDi5bdrKVIWx05ZFfwj
	 xznOG6LqHkJRi098TciWTBNKF7SPMsrGXPuVLQeFyH+S2ygl87xtI+BpEjEl3Qt2dKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MjAY3vb8;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB04C606A32C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB04C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MjAY3vb8
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso302960a12.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 18:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352792; x=1796957592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9dcVPTZXE2a7NYqmsLJf8ls+t3rIVvkFqOogJ8NtyC0=;
        b=MjAY3vb8irmQjME4IKafSN1khIM4odc7BD0+Oq1GffarOXzPi8Amd3aD4DuyWM/Gqu
         9PCaDc6Vq7XBS6xAtk7oA2TRAmckDnPBip4DKtFDbPBIIBuDh58aKZSwUtgtSHJ4gTHd
         +k1nfJ+DM/VTfFOh4j8S9KljHrbzssMvNb9Kg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352792; x=1796957592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9dcVPTZXE2a7NYqmsLJf8ls+t3rIVvkFqOogJ8NtyC0=;
        b=SU4at5ck8VMK7jrmET107G+mvLZkAyJsfmJXqnYg95x2GvrweltTuWlRWs4Nr4SN4v
         kxxykMcM7PrF6b39CgqDHiDLRLr3UfuxmOGLq4SS6K2gfm0+57yQQFYytYDy4zX4PAOE
         BSRB5zotev2sr+XbkmDPDKnTfugZy4j8wOnMZ4jnI0LuhuYVPC/oH9cGMO95XF3aKc/f
         /Ck2L66ogejlUSxVVCUm/Ob4RDO49qSEQrI2bJQ2pFk+OdpWVW69zS41syvmBzz2igg9
         /S7d6IHmcxThQ4HeBnjntGbe3xqJ6EL+ekreCDuyDOgpl0jPDdrKTEwFU3LoOxyRoUEN
         LAUA==
X-Forwarded-Encrypted: i=1; AL+hErGUVDM19MkUe/6ltrFwNpJ+XeSZt1XCpPhwRL3oe1YDfEMaKPIsuaRXZBGdBbc6INP1hw11h5xEcVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l9dtekgJS9mc6tLm/d89X/e9eNaxPZqIfvhGvdGdu3cCcnlTB
	dFeG2yLtFKIolVoXUWpLp+H+2TgfftwFSDWj8w/pZamAlJYDRNpm+L2MdZCUy4ko8A==
X-Gm-Gg: AZFdTZdCriRbPtdLpKe5jAboeH5WiTmIFVarKshmqlI9px/vMBdZCyubJVuZGOEi4hl
	9jNIP7cV0/K9BvZiiHaT7M8RnkxRi1bwTlfd1gWYMxOV96ESJT/NVUd2b0q3c3d/QNYb1O+rF7x
	gsxj6pRHFteY8S5ZtIl5Mh++p+h5DkEs0Re7pn9jTpuJe2RfggoIsq8BYST85t+1DTckgsiMD0Q
	MwF+98buDqjpE8Ox6MF4HYCPIfFAkyAR04Ho9rL+jJXnCnDTBVxSWKeF2U7SVFSa462Js8XUNJT
	w2gZRthqu3XJys06XOKV77ajJ0lUdX3F1TblADVaqmz8IM8hzHhYcBhYPUlKTR3hJY9e17WVz/+
	HjGweeBXe61esA/iOY+FOiIjUiklxxi0jSPz6GgkIvVDohNXGh2cDiYe7i/KaGFE8SEMHgC78ob
	X+06QLD1lAnQlWSgrGGjwFrxgXWbSgEVSAF40mf700qfzwnMI9FHX4VRWZOxnoxR4ppXwmTjc/B
	D+gsdSEXdL+Ai7PgOdsk1qDownvdlS6HQxT+FGapSgvxZMncyNdZELkBsLc2bzkUGhwRnDlsaky
	Wkq9sMmkxPGXYgR+6xnyvApViSgKcxMlfm1zVbK/jwTrUXrBlCOGj1jzIYK0xXTWRidhxiGsJr6
	dzfrz
X-Received: by 2002:a17:90b:548c:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b5e06baec8mr482002a91.37.1796352791763;
        Thu, 03 Dec 2026 18:53:11 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce1237dfbafsm395611a12.24.2026.12.03.18.53.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:11 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Matthias Kaehlcke <mka@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Johan Hovold <johan@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>
Subject: [PATCH 0/4] usb: of: Fix root-hub raw port lookups and graph handling
Date: Fri,  4 Dec 2026 10:52:38 +0800
Message-ID: <20261204025243.807657-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Hi folks,

This series is targeted at usb-next (v7.5). Note two -next dependencies:
- During auditing for patch 2, a port-numbering mismatch on
  qcs6490-rb3gen2.dts was found and applied to qcom's -next branch
  (arm64-for-7.5, commit eba979cb2d94, [4]). Since that fix is queued
  for v7.5 rather than v7.4 fixes, this series should go through
  usb-next rather than usb-linus (and stable backports of patch 2 also
  require eba979cb2d94).
- Patch 4's hunk in drivers/usb/core/usb.h relies on context from
  commit f7a3812c85c4 ("USB: hub: call ACPI _PRR reset during port
  power-cycle on enumeration failure") in usb-next, so it does not
  apply cleanly to usb-linus.

On xHCI controllers, HighSpeed and SuperSpeed downstream ports are split
across two logical root hubs (primary and secondary HCDs) that share a
single device tree node. As a result, a root hub's logical 1-based port
index does not always match the controller's raw port number used by
device tree child nodes (reg = <N>) and 1-based OF graph ports (port@N).

These issues came up while working on M.2 E-key USB power sequencing
support [1] and downstream port OF graph bindings for USB host
controllers and dwc3 [2]:

- Patch 1 ignores OF graphs with port@0 or an unnumbered "port" node in
  usb_of_get_connect_type(), avoiding false USB_PORT_NOT_USED markings
  on legacy dual-role and 0-based snps,dwc3 device trees (as discussed
  with Neil Armstrong [3]).
- Patch 2 adds usb_of_find_raw_port() and uses it in both
  usb_of_get_device_node() and usb_of_get_connect_type() so all root
  hub OF lookups use raw port numbers.
- Patch 3 stops skipping secondary root hubs in
  onboard_dev_create_pdevs(), allowing standalone USB 3.x onboard
  devices without a peer-hub to be created while keeping dual-speed
  hubs deduplicated on the primary HCD.
- Patch 4 checks that a newly enumerated USB device's VID/PID matches
  its device tree node's compatible string and warns on mismatch
  (which will intentionally flag a few pre-existing mismatched device
  trees, such as verdin-dahlia, mt8390-grinn-genio-sbc, helios64, and
  meson-libretech-cottonwood).

Patch 1, patch 3, and the OF graph raw-port lookup in patch 2 were
flagged during reviews by an AI coding agent (Antigravity). Patches 1
and 3, as well as this cover letter, were drafted by the agent and
reviewed by me; patches 2 and 4 were written by me.

The series was compile-tested with W=1 across arm64 (USB=y/m,
USB_ONBOARD_DEV=y/m/n, USB_LEDS_TRIGGER_USBPORT=y/m/n) and i386
(OF=y/n, USB=y/m, per-commit), and runtime-tested on an MT8195 Cherry
Dojo Chromebook (with pending driver and device tree patches from [1]
and pending USB hub / Type-A connector device tree patches):
- On xhci0 (SS raw port 1, HS raw port 2), onboard-usb-dev created a
  single platform device on usb-hub@2 (parent usb1, usb5e3,610) with
  both 1-1 and 2-1 bound and no duplicate on usb2.
- 1-1 and 2-1 matched usb-hub@2 and usb-hub@1 with no compatible
  mismatch warnings and connect_type=hardwired (removable=fixed).
- External hub ports (port@3) and xhci3's M.2 port (port@1) reported
  connect_type=hotplug (removable=removable) with expected port
  of_nodes; unpopulated hub ports reported "not used" and xhci2
  reported "unknown".
- The port0 != NULL ignore path in patch 1 and the standalone USB 3.x
  onboard device (without peer-hub) path in patch 3 remain
  compile-tested only.


Thanks
ChenYu

[1] https://lore.kernel.org/all/20260916075745.3549953-1-wenst@chromium.org/
[2] https://lore.kernel.org/all/20261014082037.1774672-1-wenst@chromium.org/
[3] https://lore.kernel.org/all/03375a31-0ac6-47a4-b0dc-6327080e1622@linaro.org/
[4] https://lore.kernel.org/all/20261130113021.611298-1-wenst@chromium.org/

Chen-Yu Tsai (4):
  usb: of: Ignore 0-based or unnumbered OF graphs in
    usb_of_get_connect_type()
  usb: of: Use raw port numbers for root hub OF lookups
  usb: misc: onboard_usb_dev: Create pdevs for secondary root hubs
  usb: of: Check compatible string of device node

 drivers/usb/core/hub.c                   |   3 +
 drivers/usb/core/of.c                    | 123 +++++++++++++++++++----
 drivers/usb/core/usb.c                   |   8 +-
 drivers/usb/core/usb.h                   |   8 ++
 drivers/usb/misc/onboard_usb_dev_pdevs.c |  26 ++---
 5 files changed, 124 insertions(+), 44 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

