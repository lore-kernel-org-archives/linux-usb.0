Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711408;
	b=al+5XxJDM5MoQ7Z38gpk3cg4YTGQ1BQM4jtOCchXVbp+IsgoZnavckjef8bSrlIkqhd+
	 hRZwv17fHLkglhFvr/bnl/PYp72Yh4I1MQmwYmRPOwubFTXcPmUy+8/HlV3cDoc93hg/N
	 06+eoL2gTSI2o6ln+KsV9z1pViZ5O0Iw9qfvUzMQoCBSfCgpPTZCmzHJ9DnajywCZrZzE
	 GZ1mHc6aIxXszMSOdbvoN1uzVvTW3BY8sQdrzhEfSdykqeijRC53KtOllu+HNjm2Eo2Vo
	 BSyKA+jq8pK8PLjNgHc09fEN2W1xPGdUNQl1gq5A2UjDAtyPnEGDxMq/PtNeACw5r6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711408;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=xgls1Bzrn6RDLa9advsz9Yq5ZVGmd7YOKuL+tMkhn6A=;
	b=F7gvNH9dIeqMqzJ5OfsUV305fpSxBEMqWQ4eoRKsLstDEnyAfdH03DDufqun4v5Q/dOL
	 pElLvFtUUspPxIAfror177Nym285jF5Jo4gtTUbG/YkZio3MXqGCLJGp7XVp42e2Og1P0
	 6ez9mgfgT/QfNWVVn27KkP9QJe3iBLBOz5WAeJMnwNT8F585/E8CQwl5KjNTlbgHDrf3L
	 Y6xoVqZGC0+OcSGH7lQqzN7nvXf6Hzt9E7Cbg8QpiPjtO5ZxuzNjnvn1hNvn9kcBitQpw
	 dBvVC4gczXNFK0HRPpcxKFm8ru0/PMgL7EM7BGU6hphJVLmj6MBQCgYFCrX4ZEAPHpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b="cDwH/otQ";
	arc=none smtp.remote-ip=57.103.79.123
Received: from outbound.st.icloud.com (st-2005j-snip4-11.eps.apple.com [57.103.79.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93123606A684
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 10:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93123606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=cDwH/otQ
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 457DF1800567;
	Thu, 31 Dec 2026 10:03:22 +0000 (UTC)
X-ICL-RepId: 01a2cb8d-de9e-7e40-a30a-24cc06aa2735
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711406; x=1830247406; bh=xgls1Bzrn6RDLa9advsz9Yq5ZVGmd7YOKuL+tMkhn6A=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=cDwH/otQhtN5ZCAF9p90PLEXzTd0HndHWc7ySjHCQsX6swH/XmHBgBG65NSVpqXYy+jJJANAbC/9nwbrPZgmgE73lBKLNcTC79wCid0RcvcDiW/YOrqa3/FoIxFsFO+ETqqC3wckPRIlNPPmDELAjIZebIzAfdp0xw3qNAep6SmEXaxWBE6RBWEPREMf2UseE/Ocw66eAFcfWwc9TeP2VBNHOPgUG2reNykwKYfzjl1OySZW7bqszdXto+IPUegxVo0QO86XQpOf+3yCGtXLwQU2UpU6BHNxp/YHkJArY4IxJqLpv4PfcdGLlVpyZ7ApfopeklFkm1rDDMZpi6z/LQ==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id B5A04180023A;
	Thu, 31 Dec 2026 10:03:19 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 0/7] usb: support HiKey960 USB hub, HS switch, and Type-C VBUS
Date: Thu, 31 Dec 2026 02:03:06 -0800
Message-ID: <20261231100313.16933-1-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-GUID: irJD0VrfcttJiqQ0WXCSALdXzpq_3ies
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXxoSqlZlXoj9w
 BnffKC4ElXAazGqm7auI+C0S1Amya8LE6tZvY2fJrjo2lLLz0+SmGeS0PttEG9i/MPu2SEomu13
 hfMjfy+VzfiUuknbeINTe9knIgGa0Fs=
X-Authority-Info-Out: v=2.4 cv=LMfz05W9 c=1 sm=1 tr=0 ts=6b36286c
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22
 a=DQNyVv6Damu5ko3fWwIu:22 a=nYnzan7ut0zmmFjXVcYA:9
X-Proofpoint-ORIG-GUID: irJD0VrfcttJiqQ0WXCSALdXzpq_3ies
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX8a+rY1vnrYbq
 5f4pudcB/SZobE0Q5JVfhLUEdv/AYkx4XEMn0M7AErr1HDq9F7GKUdV9ni6Pi1axG8qA7NLRJJQ
 c28QisVYog1CnxxmMnJS864UDqZ95Z8fIQoIBZkk7rBL6zQY8F0qJj31RbVGcMDEV7fXv74BAZk
 qskEVqc8fp5JsnbnHh1+B100AS3Tpyz20xVRUFT2WWAiVKIDVZat3On4xmTkmZWQZg9oWVRC+DL
 4tXZxscoCgcK8emp77cB0IpiWxdRSl/CuxA35uSrM0fVHCGzCXRMn86poTAD1fmGCs7lWq8EXlb
 06MOctvrSjLNll982itS9vYHB771G5NOkzi367GBMLLiQS2z88TIqzU2Jhol/8=
X-JNJ: AAAAAAABe0Mm9TX+t02Tx68rYOraXQMtweMlwSFtMmxrKtkoaz+62LHLz3hoQO/Vi6MvHw
 wWg+GJYiuHvdnR+116ec1p67xdB0Gv1+H4GMcTq3bKBe33grdUupECSIj0ACcYm7iEf85S
 NZ1dhDgPc3jGjJvLFlOExCCVnGPsGB0k+nfU0+ML6/17NyHTeokjwYz0Bu7uubc5IJo0M0
 HDI1jlGs4iy65knZkI+xkOkLabWPVN02kALFBgNhPC/p+pjXtG4scCKzhtDNuIR5Zh2vxJ
 +KPlNDLFrruJqM3Y61VVT9H5EEvNUVSiuLFikU/wlZ12qmCxyanklMUYYR4FgV2EJUfbED
 b/RP7OBn8IDkatFIdiyb5BKJSdNGaGsL347I3xA8BNLhRNBVS0zLF6Snuq5SEfJelW5voQ
 iMROcbMd6cNlklx7wWY3yd7bttTRdSUl0E+ZOK297/ktZZGYtV3bcKjXACXRw1lcrkW+nV
 VzNJSz7cTitjnDiLNhNZuxPVcpipcPDqjXaVLCXp5I4nAcIlWBz3t1rQ7oUyq4FU/oAlII
 rxmcxUi3IvBf4c3zY78MkbouFrWJIWE1zR/3UuEsPLnnWtx5yoION0XrYU8G2cQ055A+im
 hHoVgHVNvi5OWdEdNOVpG+7FKFxM30DmfqlSckIFodilWn90b/6A30GSeSL85Pd8Euad0I
 g05+RHT2xbIk4kpcYzSU2yujvdS+YuRf/YVnhrNNm1+412ZKAjHfDJkZMwHIht+nLxz2gQ
 isj17bXByscqSLoiehlWccStvjcOorcmfqEaYuxD8CKqPep4xiKP4pmTRRS+nKl8iS3i9G
 VEFfPjkI1hA8kj8I/Ckx0R/0K7+ouEBwzZLjiiWQadOVHi9Ogot5qDU5RxS1oPatz8Xx8P
 XM6fDrp/i8n/9eoxuMlz00/pDV99CmQUjk5ezPtpAdFh9ckDMAN3URa8FcX4tZzATzBOr6
 RaBnmhExbVGWDXVJmEmP40dL1a/XScVU481UnQIa/zgkg+ApkIoiEYE+IVNQi/yHdNZ/Fs
 eNXeSrviBUc2/yUnnIZVZ/IFdJhuTihqSPGoInK3YO8K9CPvuSdVDFK07mtiYR13cp97/7
 QeTK8QUbCRCErtNgN0AcqVQpm93oqOa/5AlYuFOtDfr2l1z5UssN1JPSnl6/ggsv/9r8sJ
 rrtQKjtn5APBU22qo757u6EifrI5fvbPpDj7q9hgUJjSVqsULM+NReVm+gV6AslApYj7QB
 KvIaClCeutnl4Vx2FW4AIDlIRCp6updJ4JsSmxcyKzIjjex6IhICTrBxmMfdwpjoeOEw0r
 Ggc6lrSihp21+peeyPag/cnNIDf/pUUA4UzPBFtMwRV8Z4FLEXdpY=

HiKey960 connects its single DWC3 controller through three discrete board
components (HiKey960 rev A schematics, sheets 17-18):

  1. U1701 (HPA00615DRVR): Type-C 5V VBUS switch enabled by
     GPIO_202_VBUS_TYPEC, feeding J1701 and RT1711H VBUS.
  2. U1702 (onsemi FSUSB30): 2:1 USB 2.0 High-Speed D+/D- analog switch
     controlled by GPIO_206_USBSW_SEL (0 = Type-C J1701 HSD1, 1 = onboard
     USB5734 hub HSD2). SuperSpeed lanes go directly to USB5734.
  3. U1803 (Microchip USB5734): 4-port USB 3.0/2.0 hub powered by U1802
     (3.3V LDO, GPIO_046_HUB_VDD33_EN) and U1801 (always-on 1.2V LDO).

The legacy out-of-tree "hisilicon,usbhub" driver (hisi_hikey_usb.c) was
removed in commit 9bcb5dbf0d02 because it combined these three separate
devices into a single synthetic DT node without an upstream binding.

This series replaces it by describing the actual hardware using standard
subsystems:

  - Patch 1 limits dwc3_setup_role_switch() to populate only a direct
    "connector" child node so onboard-usb-dev can manage hardwired peer
    hubs under a dual-role dwc3 controller.
  - Patches 2-3 add Microchip USB5734 (0424:2734 / 0424:5734) support to
    microchip,usb5744.yaml and onboard_usb_dev.
  - Patches 4-5 add a DT binding and generic synchronous usb_role_switch
    relay driver for GPIO-controlled 2:1 USB 2.0 HS switches.
  - Patches 6-7 wire the regulators, USB5734 hub, FSUSB30 switch, and
    RT1711H vbus-supply in hi3660-hikey960.dts and enable the switch
    driver in arm64 defconfig.

Tested on my HiKey960 running Linux 7.4:
  - Both USB 2.0 (0424:2734) and USB 3.0 (0424:5734) hubs enumerate and
    bind to a single onboard-usb-dev platform device, with downstream USB
    Ethernet (asix) working.
  - Role switches via sysfs (none -> device -> none and none -> host ->
    none) switch GPIO_206 cleanly, power USB5734 off in device mode and
    back on in host/none mode, and re-enumerate downstream devices with
    no kernel warnings.
  - Verified with checkpatch.pl --strict, dt_binding_check, CHECK_DTBS=y
    on hi3660-hikey960.dtb, and W=1 compilation.

Yating Zhou (7):
  usb: dwc3: drd: only populate connector child node
  dt-bindings: usb: microchip,usb5744: add USB5734
  usb: misc: onboard_usb_dev: add Microchip USB5734 support
  dt-bindings: usb: add GPIO-controlled 2:1 USB HS switch
  usb: roles: add GPIO-controlled 2:1 USB HS switch driver
  arm64: dts: hisilicon: hi3660-hikey960: add USB hub and HS switch
  arm64: defconfig: enable USB_ROLES_GPIO_HS_SWITCH

 .../bindings/usb/gpio-usb-hs-switch.yaml      | 122 +++++++++++
 .../bindings/usb/microchip,usb5744.yaml       |  17 +-
 .../boot/dts/hisilicon/hi3660-hikey960.dts    |  98 +++++++--
 arch/arm64/configs/defconfig                  |   1 +
 drivers/usb/dwc3/drd.c                        |  41 +++-
 drivers/usb/misc/onboard_usb_dev.c            |   2 +
 drivers/usb/misc/onboard_usb_dev.h            |  10 +
 drivers/usb/roles/Kconfig                     |  12 ++
 drivers/usb/roles/Makefile                    |   1 +
 drivers/usb/roles/gpio-usb-hs-switch.c        | 204 ++++++++++++++++++
 10 files changed, 476 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml
 create mode 100644 drivers/usb/roles/gpio-usb-hs-switch.c

-- 
2.47.3

