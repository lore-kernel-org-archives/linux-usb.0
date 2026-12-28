Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464396;
	b=N1JoxzfBekhHDb0rG+BiPAaU2/3N/q+aaryF9fuiJxWPxRqTAzYmoUZxh57nFPQclMgi
	 RK3Zpet78N9eDPsQjRfYmTfb2Q3cbb/tlpwngMegXmBCRlpjysg/3ovr7kxWZLa0lHcZ/
	 9p1NQOYn5f5hjfspNglK+UFFtv/oqRV6MOfrxYxxGeWz9QWKwI9I+3P0jqtU+tnWZYeHO
	 3hR/4J53fbjOvPhsTqFbgERNOpKlP/7JWWOsL8Bkzq8ZZUZCefiIIW1yt0fpwsFp+8l2Q
	 CLo1xXYng1NTpPl+MVLkFRDhhp32FS2f2kbBXPAAsfDqShReI3vgtVIuVucVk9zb0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464396;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=XsusRuxluvFzqFVp5SSQptHdMnBcWl1+vXrOAJ6wpsY=;
	b=BiCesaDvwY7hndnjkqirvcogYluptdMSlHnvLo4UvsF9FKwOb6UDHL9JDXPSCCYtS4tQ
	 +IU+ULBURTqwIomtpfs66HHR6fOncfLN5rVr2TnsT+VaehfEGBdLA3u5khxG14woyshJG
	 j3HcxH9GjWeG89RpGLc9aes3vNR8A4dDsugLGUEi77O6MjW9A2wVQEUQKcddzSwx79aQs
	 C2f5kwvdRBMyPQSPmvOoltxFLEP+/SU+nqKom/fyHydi28Hrob62Yg5AU96XPvfEXupxT
	 5vPdPlrhiU3sX8x4Q4V/DXTuVsENg7nQY1xfcHvDxxyGDbNpwugebup7FmhcnwOS78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKHg8zxR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D925606A31F;
	Mon, 28 Dec 2026 13:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKHg8zxR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8FA1F000D9;
	Mon, 28 Dec 2026 13:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798464396;
	bh=XsusRuxluvFzqFVp5SSQptHdMnBcWl1+vXrOAJ6wpsY=;
	h=Date:From:To:Cc:Subject;
	b=lKHg8zxRXwAUyFETLRFPNDwzz/CICf3NWB6JqxpxqTP4nFFpkysDNt7W1E4VDF4at
	 0/9pYJRS+LRvEBcrWZuB+u9TUAmfo41H7XDjGBqZ29lEKE+rpIetLdjb6XWxL2Dklb
	 5oFuQfrLBBO3TviN+uA75xkKPwyClz0j6o1k4OTk=
Date: Mon, 28 Dec 2026 14:27:09 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [GIT PULL] USB/thunderbolt driver updates for 7.5-rc1
Message-ID: <azJjrTkZsC-gsciS@kroah.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git tags/usb-7.5-rc1

for you to fetch changes up to 190437dbf86ed6ae20b8d57d45f9c559c49abfe9:

  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support (2026-12-17 16:05:50 +0100)

----------------------------------------------------------------
USB / Thunderbolt changes for 7.5-rc1

Here is the big set of USB and Thunderbolt driver changes for 7.5-rc1.

Included in here is the usual, lots of driver updates and fixes, now
that the LLM bots are finally digging into the gadget driver mess that
we have, with semi-reasonable results.  A short summary is:
  - Thunderbolt driver updates and additions, specifically the
    usb4stream work and lots of dma tunnel fixups.  Hopefully this all
    works better now on a wider range of systems.
  - lots and lots of typec driver fixes, additions, and updates.  This
    is the majority overall of the changes here, due to new hardware
    additions, and again, people letting LLMs run loose on the
    complexity that is the typec api and hardware interfaces.  Hopefully
    should be much more stable now on more odd hardware types
  - usb gadget driver updates, so many of them.  Loads of reference
    counting "fixes" for removal races, such that it's amazing that any
    of this seemed to work at all for people.  Turns out that these
    theoritical issues have been there for a long time, but in the real
    world, no one really ever hit them, so they are very low priority.
    Hopefully soon these are all flushed out, or older drivers removed
    due to no one needing them anymore (Android having moved on to the
    "modern" gadget api years and years ago.)  But those cleanups are
    for future kernel releases, what we have here is a good start.
  - usb serial driver updates and fixes and device id additions
  - usb misc driver updates
  - dwc3 and dwc2 driver fixes and updates for more hardware types
  - chipidea and cdns3 driver updates
  - minor usb host controller updates and "fixes"
  - musb driver fixes
  - usb storage driver "fixes" for purposefully-malicious devices.
  - other small usb cleanups and spelling changes and other tiny changes
    all over the usb driver tree.

All of these have been in linux-next for a while, with merge conflicts
only, which I'll send separately from this pull request to help with the
resolutions.

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

----------------------------------------------------------------
Adam Simonelli (1):
      USB: serial: visor: add device id for PalmSource device

Adrian Ng Ho Yin (1):
      usb: dwc3: add Altera Agilex5 support to generic platform driver

Adriano Cordova (1):
      usb: gadget: inode: fix use-after-free of struct ep_data

Ajit Singh (2):
      dt-bindings: usb: ti,tusb1046: Document no-hpd
      usb: typec: mux: tusb1046: Support no-hpd

Akash Kumar (2):
      dt-bindings: usb: cypress,cypd4226: Add cypd6129/cypd6229 support
      usb: typec: ucsi_ccg: Add cypd6129/cypd6229 OF device IDs

Alex Guo (1):
      USB: gadget: fsl-udc: allow high-bandwidth isoc requests up to mult packets

Alexander Sowarka (2):
      dt-bindings: usb: Add JMicron JMS581 USB storage bridge
      usb: misc: onboard_usb_dev: Add JMicron JMS581 bridge

Alexandre Becholey (1):
      usb: image: microtek: limit REQUEST SENSE transfer to the sense buffer

Alexey Charkov (10):
      usb: typec: tcpm: Stop a source from repeating a cable Soft_Reset
      usb: typec: tcpci: Receive SOP' only while sourcing VCONN
      usb: typec: tcpci_rt1711h: Enable SOP' communication
      usb: typec: fusb302: Tell SOP' messages apart from SOP
      usb: typec: fusb302: Enable SOP' communication
      usb: typec: fusb302: Send PD messages longer than one SMBus block
      usb: typec: tcpm: Record the partner's Product Type VDOs
      usb: typec: fusb302: Keep interrupt flags across a failed register read
      usb: typec: hd3ss3220: Use the interrupt trigger from firmware
      usb: typec: hd3ss3220: Clear the interrupt status before reading the state

Amber Kao (5):
      dt-bindings: usb: Add ITE IT8851/IT8853 Type-C PD controllers
      usb: typec: ucsi: Add ITE IT8851/IT8853 Type-C PD controller driver
      usb: typec: ucsi: itepd: Add DisplayPort alternate mode support
      dt-bindings: usb: ite,it8851: Add IT527x and IT885x series support
      usb: typec: ucsi: itepd: Update descriptions for IT885x and IT527x series

Amit Sunil Dhamne (5):
      dt-bindings: connector: Add time property for tSenderResponse
      usb: typec: tcpm: Allow configuring tSenderResponse via fwnode
      usb: typec: tcpm: only call get_current_limit() for cc=Rp-def
      usb: typec: tcpci: implement get_current_limit
      usb: typec: tcpci_maxim: implement get_current_limit

Andrew Goodbody (1):
      usb: musb: musb_dsps: Wait for controller reset

AndrÈ Draszik (5):
      usb: typec: tcpm/tcpci_maxim: fix invalid wait context
      usb: typec: tcpm/tcpci_maxim: init wakeup before irq
      usb: typec: tcpm/tcpci_maxim: fix vbus regulator UAF on unbind
      usb: typec: tcpm/tcpci_maxim: only complain about vbus when sourcing
      usb: typec: tcpm/tcpci_maxim: report BC1.2 current limit

Anfernee Cao (1):
      usb: musb: fix double put of gadget device on setup failure

Arbab Haider (1):
      usb-storage: alauda: track media_initialized per port

Arina Kharlamova (2):
      usb: xhci: Fix runtime PM usage count leak in port bandwidth debugfs
      usb: dwc3: meson-g12a: disable the OTG ID interrupt at unbind

Aristo Chen (3):
      usb: gadget: configfs: fix WebUSB landing page missing NUL terminator
      usb: gadget: composite: fix WebUSB URL descriptor length handling
      usb: gadget: configfs: drop dead store in webusb_landingPage_store()

Arnd Bergmann (2):
      usb: gadget: pxa25x: prevent ixp4xx + pxa25x combination
      usb: c67x00: fix uninitialized data access

Artem Dinaburg (2):
      usb: storage: shuttle_usbat: reject oversized device-reported read length
      usb: core: reject SG URBs longer than their scatterlist

Arthur Crepin Leblond (2):
      usb: gadget: f_hid: allow setting different interval for each speed
      docs: ABI: testing: document hid interval attributes

Arun Iyengar (3):
      usb: typec: tcpm: Cancel the timers before destroying the worker too
      usb: typec: tcpm: Don't cut a pending state delay short on a re-queue
      usb: typec: fusb302: Toggle with the default Rp current

Asdlerto Korry (1):
      usb: typec: ucsi: Fix printing of a fwnode with %pOFn

Atharva Tiwari (1):
      usb: acpi: Get correct location data for Apple macs

Ayush Yaduvanshi (1):
      USB: sisusbvga: stop initialization after first failed request

Bjorn Andersson (1):
      dt-bindings: usb: cypress,cypd4226: Allow pinctrl properties

Blake Alexander (1):
      usb: typec: ucsi: log invalid UCSI version of 0

Bruno Thomsen (1):
      USB: serial: cp210x: add ID for Kamstrup 1900 MHz frontend

Carlo Caione (1):
      dt-bindings: usb: mtu3: Add MT8512

Changyul Lee (1):
      usb: typec: Check the alternate mode ID allocation

Chen-Yu Tsai (1):
      usb: hub: Set proper message when usb_hub_create_port_device() fails

Chen-Yu Yeh (1):
      usb: dwc2: Disable gadget descriptor DMA for Sophgo CV18XX/SG200X

Cheng Yongkang (1):
      usb: usbfs: reject SETINTERFACE while suspend is allowed

Chia-Lin Kao (AceLan) (1):
      usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work

Christian Stefan KˆvÈr-Draxl (1):
      dt-bindings: usb: amlogic,meson-g12a-usb-ctrl: add S4 support

Chuanhong Guo (2):
      usb: dwc2: Add Siflower SF19A2890 support
      usb: dwc2: Handle OTG interrupts that GINTSTS does not flag

Chunfeng Yun (4):
      thunderbolt: Fix error handling and unwind paths in nhi_probe()
      thunderbolt: Increase the lane adapter link-up timeout value
      thunderbolt: Decouple the waiting time of TB_PORT_UNPLUGGED and TB_PORT_UP
      thunderbolt: Drop WARN_ON() in tb_disconnect_pci()

Cole Leavitt (1):
      USB: hcd-pci: Do not disable an already disabled device on remove

Cong Nguyen (4):
      usb: typec: rt1719: unregister the port on probe error
      usb: typec: rt1719: unregister the partner on remove
      usb: gadget: udc: renesas_usb3: disable runtime PM on probe error
      usb: typec: tipd: do not fail probe on a connect() error in polling mode

David Heidelberg (1):
      usb: typec: tcpm: qcom: Release the connector fwnode reference

David Virag (1):
      dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support

Derek J. Clark (1):
      USB: core: quirks: Add RESET_RESUME quirk for MSI Claw

Devon Openheim (1):
      usb: common: usb-conn-gpio: skip charger registration without vbus-gpios

Dmitry Baryshkov (8):
      dt-bindings: usb: ti,usb8041: document the TUSB8040A hub
      dt-bindings: net: asix,ax88178: document the AX88179
      dt-bindings: usb: document the Prolific PL2775 USB-SATA bridge
      dt-bindings: usb: microchip,usb2514: document the USB4604 hub
      usb: misc: onboard_usb_dev: add support for the TI TUSB8040A hub
      usb: misc: onboard_usb_dev: add support for the ASIX AX88179
      usb: misc: onboard_usb_dev: add support for the Prolific PL2775
      usb: misc: onboard_usb_dev: add support for the SMSC USB4604

Dmitry Dagunts (1):
      usb: musb: host: don't add the sg offset twice in PIO TX

Elkin Cruz (4):
      usb: misc: usbio: stop resubmitting bulk IN URB on fatal status
      usb: misc: usbio: validate endpoint maxpacket sizes in usbio_probe()
      usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue error
      usb: chipidea: udc: factor out free_req_tds() helper

Elson Serrao (7):
      dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing
      usb: misc: qcom_eud: add sysfs attribute for port selection
      usb: misc: qcom_eud: add per-path High-Speed PHY control
      usb: misc: qcom_eud: add per-path role switch support
      usb: misc: qcom_eud: improve enable_store API
      usb: misc: qcom_eud: add role-based EUD control
      usb: misc: qcom_eud: fix virtual attach/detach event handling

Elvira Khabirova (2):
      usb: musb: gadget: count givebacks in busy
      usb: musb: gadget: don't flush a waiting RX packet when queueing a request

Ethan Nelson-Moore (2):
      USB: sisusbvga: remove unused sisusb_tables.h header
      USB: phy: remove unused phy-mv-usb.h header

Fabien Sanglard (1):
      usb: core: Emit KOBJ_CHANGE when usb_reset_device() succeeds

Fabio Baltieri (1):
      usb: hub: disable autosuspend for Cypress CY7C65642

Fabricio Akio (1):
      usb: dwc3: qcom: Check for L2 only when suspending a host with wakeup

Faisal Hassan (2):
      usb: dwc3: qcom: Distinguish PM and runtime suspend/resume paths
      usb: dwc3: qcom: Disarm wakeup IRQs on system suspend without wakeup

Fei Shao (3):
      dt-bindings: usb: Add Genesys Logic GL3525 hub controller
      usb: misc: onboard_usb_dev: Add Genesys Logic GL3525 hub support
      usb: misc: onboard_usb_dev: Add missing GL3510 device ID

Felipe Infante de Castro (1):
      usb: dwc3: qcom: Restore DP/DM wake IRQ trigger types on unbind

Felix Gu (4):
      usb: musb: mpfs: fix phy unregister in remove()
      usb: musb: mpfs: tidy up error handling in probe()
      usb: dwc3: keystone: Fix PHY runtime PM leak on probe errors
      usb: dwc3: keystone: Fix missing child after rebind

Felix Huang (1):
      usb: phy: fsl-usb: use NULL instead of plain integer 0

Francesco Dolcini (1):
      usb: chipidea: fix race between probe and role switch requests

Frank Li (3):
      usb: musb: use dmaengine_submit() instead of ->tx_submit()
      usb: use dmaengine_get_dma_device() instead of chan->device->dev
      usb: musb: use dmaengine_desc_set_callback()

Gao Jianfeng (1):
      usb: typec: tipd: mask interrupt across suspend to fix IRQ storm

Gary Yang (2):
      dt-bindings: usb: add Realtek RTS5453H Type-C port controller
      usb: typec: add CIX Type-C PD controller driver

Gichoon Han (1):
      usb: host: ehci-sched: Don't let a bogus siTD remaining length underflow

Gil Fine (2):
      thunderbolt: Add support for shared flow control
      thunderbolt: Use restricted shared flow control for DMA tunnels on intra-domain links

Greg Kroah-Hartman (5):
      Merge tag 'v7.4-rc5' into usb-next
      Merge 7.4-rc7 into usb-next
      Merge tag 'thunderbolt-for-v7.5-rc1' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt into usb-next
      Merge tag 'usb-serial-7.5-rc1' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial into usb-next
      Merge tag 'usb-serial-7.5-rc1-2' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial into usb-next

Guangshuo Li (2):
      usb: gadget: pch_udc: Fix potential ep0 DMA descriptor leak
      usb: gadget: bdc: Fix potential ep0 BD table leak

Haofeng Li (1):
      usb: gadget: f_uvc: fix Extension Unit descriptor heap overflow

Haoli Zhang (1):
      usb: gadget: f_midi2: disable endpoints before freeing descriptors

Haowen Tu (1):
      USB: serial: oti6858: restart polling after TX allocation failure

Hemanth Selam (2):
      usb: fix typos in comments
      usb: fix repeated words in comments

Henry Tseng (1):
      xhci: increase xhci_handshake() poll interval to reduce timeout overrun

Hex Lindqvist (1):
      usb: typec: ucsi_ccg: Don't probe GPUs without a CCGx controller

Hongyang Zhao (3):
      dt-bindings: usb: Add Hynetek HUSB320 Type-C controller
      usb: typec: Add Hynetek HUSB320 Type-C controller driver
      MAINTAINERS: Add HUSB320 Type-C controller entry

Hungyu Lin (1):
      usb: gadget: configfs: update ext_prop_len on property type change

Ian Rogers (1):
      usb: typec: hd3ss3220: Propagate regmap_read() errors from attached-state check

Icenowy Zheng (1):
      dt-bindings: usb: vialab,vl817: derive subnodes from usb-hub.yaml

Igor Opaniuk (2):
      usb: misc: qcom_eud: clear the enabled state on disable
      usb: misc: qcom_eud: set the TCSR check register before enabling on QCM2290

Ilia Snezhkov (1):
      usb: typec: tcpm: restart DRP toggling on Ra/Open in TOGGLING

Ivy Lopez (1):
      usb: mdc800: fix circular locking dependency in probe/open

Jaegyun Lee (4):
      usb: gadget: f_ncm: drop datagrams larger than the NTB
      usb: gadget: f_ncm: check pending NTB tailroom before appending
      usb: gadget: f_printer: take dev->lock on copy_from_user() failure
      usb: gadget: midi2: do not repeat a MIDI 1.0 message at a request boundary

Jean-Francois Bobier (1):
      usb: typec: displayport: defer instead of failing when the port is not DFP

Jens Glathe (1):
      usb: typec: mux: ps883x: add VDDIO stabilizing delay on power-up

Jianfeng Liu (2):
      dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
      usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support

Jiayi Zhang (1):
      usb: gadget: f_mass_storage: don't hold opts->lock across unregister_gadget_item()

Joe Wang (1):
      usb: ehci: Quiesce controller before halting it on shutdown

Johan Hovold (8):
      USB: serial: garmin_gps: explicitly stop read urb on unbind
      USB: serial: usb_wwan: handle urb allocation failure
      USB: serial: sierra: fix runtime pm leak on resume failure
      USB: serial: io_edgeport: drop redundant sanity checks
      USB: serial: io_edgeport: drop redundant open sanity checks
      USB: serial: io_edgeport: deassert DTR/RTS on close() and B0
      USB: serial: io_edgeport: replace atomic command allocations
      USB: serial: io_edgeport: switch to synchronous commands

Jon Hunter (11):
      dt-bindings: usb: tegra234-xusb: Add required properties
      dt-bindings: usb: Add Tegra238 XUSB host controller support
      dt-bindings: usb: tegra-xudc: Add Tegra238 XUDC support
      dt-bindings: usb: tegra-xudc: Add Tegra264 XUDC support
      usb: xhci: tegra: Add support for Tegra238
      usb: gadget: tegra-xudc: Fix CNT65 configuration
      usb: gadget: tegra-xudc: Preserve runtime PM across system suspend
      usb: gadget: tegra-xudc: Add support for Tegra238
      usb: gadget: tegra-xudc: Add SSPX register offset to SoC data
      usb: gadget: tegra-xudc: Add default settings to SoC data
      usb: gadget: tegra-xudc: Add support for Tegra264

Joonhoe Kim (1):
      usb: dwc3: tell xHCI that it lost its state when the core is powered off

Josef Bacik (7):
      usb: storage: ene_ub6250: fail MS init on card errors
      usb: storage: ene_ub6250: report boot block errors
      usb: storage: ene_ub6250: fix write to unmapped MS block
      usb: storage: ene_ub6250: bound the disabled block walk
      usb: storage: sddr09: bound the unused PBA search
      usb: storage: shuttle_usbat: fix READ CD divide by zero
      usb: storage: shuttle_usbat: bound the READ chunk size

Joseph Telaak (3):
      dt-bindings: usb: dwc2: Add Siflower SF19A2890
      usb: ehci-pci: Skip SBRN and port-wake reads on Intel CE5300
      usb: ehci-pci: Set has_hostpc for TDI EHCI on Intel CE5300

Ju Nan (2):
      usb: gadget: Remove duplicate VIDEO_DEV dependency
      usb: gadget: serial: reject port counts exceeding the array size

Junzhong Pan (4):
      usb: chipidea: usb2: use devm_clk_get_optional_enabled()
      usb: chipidea: usb2: drop the ci_hdrc_usb2_priv wrapper struct
      usb: chipidea: usb2: add optional reset support
      usb: chipidea: usb2: add SpacemiT K1 support

Karl Mehltretter (5):
      usb: gadget: zero: Fix the ss_bulk_qlen and ss_iso_qlen parameter descriptions
      usb: usbtest: Fix the pattern parameter description
      USB: core: Fix a name that does not exist in kernel-doc
      usb: core: handle port status errors in disable_show()
      usb: r8a66597-hcd: fix buffer overflow on odd-length FIFO reads

Keisuke Tsukuda (7):
      usb: dwc3: apple: unregister role switch before taking lock
      usb: roles: wait for callbacks on unregister
      docs: usb: correct UVC Gadget streaming header links
      usb: gadget: uvc: compute isoc payload size at encode time
      usb: gadget: uvc: preserve the interval on rejected S_PARM
      usb: gadget: uvc: handle scatterlist allocation failure
      usb: gadget: uvc: avoid truncating later frames after isoc misses

Konrad Dybcio (5):
      thunderbolt: nhi: Clear ring interrupts when not using MSI-X
      usb: dwc3: Resend full Data Packet for non-compliant USB3.1 devices
      usb: xhci: debugfs: Expose the USB3 tunneling ext_cap register value
      usb: xhci: Honor portsc register tunnel mode (PORTSC.TM) bit if valid
      usb: xhci: Use update_device overrides for tunnel reporting

Krishna Kurapati (9):
      dt-bindings: phy: Add PHY_TYPE_EUSB2 definition
      include: linux: phy: Add phy attribute "type" and associated helpers
      phy: snps-eusb2: Set phy type to EUSB2
      phy: qcom: m31-eusb2: Set phy type to EUSB2
      usb: dwc3: qcom: Modify interrupt handling for eUSB2 Phy targets
      usb: dwc3: qcom: Add support to skip phy management by USB core
      usb: dwc3: host: fix props[] overflow to accommodate skip-phy-init
      usb: dwc3: Add description for skip-phy-init property
      usb: core: hcd: Remove unused set_mode() of PHY_MODE_USB_HOST_SS

Krzysztof Kozlowski (3):
      dt-bindings: usb: snps,dwc3: Correctly restrict number of resets
      dt-bindings: usb: amlogic,meson-g12a-usb-ctrl: Correctly restrict number of resets
      dt-bindings: usb: ci-hdrc-usb2: Disallow ULPI subnode for non-Qcom variants

Kyle Farrell (3):
      usb: gadget: f_uac2: avoid truncating calculated bandwidth
      usb: gadget: u_audio: pass channel counts explicitly
      usb: gadget: f_uac2: allow explicit channel count independent of channel mask

Kyle Tso (2):
      usb: typec: tcpm: Fix out-of-bounds read of the pds and pd_list arrays
      usb: typec: tcpm: Clear pps_data in tcpm_reset_port()

Lee Youngjoon (3):
      usb: typec: ucsi: gaokun: Return connector numbers from refresh
      usb: typec: ucsi: gaokun: Validate port updates before acknowledging them
      usb: typec: ucsi: gaokun: Defer missing USB events per connector

Leon Romanovsky (13):
      wifi: mac80211_hwsim: lock device for manual driver binding
      Bluetooth: btusb: Fix MediaTek ISO claim locking
      USB: Lock interfaces during manual driver binding
      USB: serial: Register USB drivers with their owning module
      USB: Reject claims of DT-disabled interfaces
      USB: Reject usbfs connect requests for unregistered interfaces
      USB: Release interface claims according to binding state
      USB: Reject claims after interface registration failure
      ALSA: usb-audio: Release interface claims when probe fails
      USB: Pin modules for unregistered interface claims
      USB: Add helpers to release unpublished interface claims
      USB: Unwind interface claims after registration or binding failure
      USB: Drain usbfs when a device is unregistered

Lin Tzu Yang (1):
      usb: gadget: f_uac1: fix return value of string attribute stores

Lingfei Cheng (3):
      usb: gadget: net2280: remove sysfs file before unmapping registers
      usb: gadget: udc: renesas_usb3: free IRQ before EP0 and PRD cleanup
      usb: gadget: aspeed_udc: free IRQ before releasing the DMA buffer

Linus Walleij (1):
      usb: gadget: pxa25x_udc: Support combined PXA and IXP4xx builds

Liu Chao (1):
      usb: gadget: bcm63xx_udc: fix dequeue of unqueued request

Liu Junyuan (1):
      usb: gadget: udc: avoid tracing failed request allocation

Lorenzo Ferrari (1):
      usb: musb: mediatek: Release the usb_phy before unregistering it

Louis-Alexis Eyraud (3):
      dt-bindings: usb: mtu3: fix mediatek,syscon-wakeup enum indentation
      dt-bindings: usb: mtu3: add support for MT8189 SoC
      usb: mtu3: add MT8189 remote wakeup support

Luca Cecchi (2):
      usb: uas: implement .change_queue_depth to allow per-device queue depth override
      usb: uas: add US_FL_QDEPTH_075 quirk to cap queue depth at probe time

Luca Weiss (1):
      usb: typec: fsa4480: Report switch & mux events to codec

Malcolm Macdonald (2):
      usb: dwc2: gadget: NAK OUT endpoints that have no request queued
      usb: dwc2: gadget: return to L0 on resume when no low-power state was entered

Manuel Herrmann (1):
      media: uvcvideo: Add support for NV21 pixel format

Maoyi Xie (1):
      USB: iowarrior: use kzalloc() for the interrupt-in buffer

Marco Felsch (1):
      usb: typec: tcpci: add alert.fault handling

Marek Szyprowski (1):
      Revert "usb: dwc3: Resend full Data Packet for non-compliant USB3.1 devices"

Marek Vasut (4):
      dt-bindings: usb: dwc3: Document Renesas R-Car Gen5 DWC3 xHCI USB controller
      usb: dwc3: dwc3-generic-plat: Add ST STM32MP2 DWC3 xHCI USB controller glue
      dt-bindings: usb: generic-ohci: Restrict access-controllers to ST STM32MP2 SoC
      dt-bindings: usb: generic-ehci: Restrict access-controllers to ST STM32MP2 SoC

Mario Behn (1):
      usb: chipidea: udc: give up when the endpoint halt bit is not taken

Mario Limonciello (3):
      USB: hub: call ACPI _PRR reset during port power-cycle on enumeration failure
      thunderbolt: Always generate the USB4 host router UUID
      Revert "usb: pci-quirks: always assert xHCI OS ownership"

Mark Pearson (1):
      usb: typec: ucsi: Retry if notification enable timesout

Mathias Nyman (2):
      xhci: Don't read the next extended capability header when id is 0
      xhci: dbc: advance transfer ring dequeue pointer

Matt Davis (1):
      usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is registered

Max Andreev (1):
      usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS

Mehmet Fide (1):
      usb: gadget: u_serial: implement flush_buffer

Michael Reeves (1):
      usb: typec: tipd: assign partner identity to persistent memory

Michal Pecio (1):
      usb: xhci: Relax high-speed bulk max packet size rules

Mihai Sain (1):
      usb: host: ehci-atmel: Use dev_dbg() for debug messages

Mika Westerberg (2):
      Documentation/thunderbolt: Update Mika Westerberg's email address
      thunderbolt: debugfs: Use DEBUGFS_MODE with path config space access

Mika Westerberg (Intel) (26):
      thunderbolt: Avoid leaking of DMA tunnel after XDomain removal
      thunderbolt: Tear down DMA tunnels on every XDomain removal
      thunderbolt: Delay re-pairing DP IN/OUT if DPRX negotiation fails
      thunderbolt: Call DP tunnel activation callback with tb->lock held
      thunderbolt: Re-apply Alpine/Titan Ridge flow on resume
      thunderbolt: Return -ESHUTDOWN when control channel is not running
      thunderbolt: Add usb4_port_hotplug_disable()
      thunderbolt: Move tb_plug_events_active() before tb_switch_reset_host()
      thunderbolt: Add tb_port_state_is_up()
      thunderbolt: Split host router port reset into a separate function
      thunderbolt: Reset topology after suspend-to-disk
      thunderbolt: Drop tunnel discovery without HopID allocation
      thunderbolt: Always take domain lock when tb_tunnel_put() is called
      thunderbolt: Assign domain to the routers in KUnit tests
      thunderbolt: Rework tunnel credit allocation
      thunderbolt: Add KUnit tests for shared buffering
      thunderbolt: Add and remove XDomain services outside of the state work
      thunderbolt: Unregister XDomains when the domain is removed
      thunderbolt: stream: Keep better track of the HopIDs
      thunderbolt: stream: Validate the ConfigFS group name more strictly
      thunderbolt: Allow DMA tunnel also between two lane adapters
      thunderbolt: Add KUnit tests for lane to lane DMA tunnels
      thunderbolt: Add tb_xdomains_enable_paths() and tb_xdomains_disable_paths()
      thunderbolt: stream: Introduce USB4STREAM coupling
      Documentation: thunderbolt: Document USB4STREAM coupling
      thunderbolt: Do not clear HPD when tearing down DisplayPort tunnel

Mike Rapoport (Microsoft) (1):
      USB: usbfs: replace __get_free_page() with kmalloc()

Mingjin Ge (1):
      usb: xhci-mtk: add MT8189 remote wakeup support

Mohammad Mosafer (1):
      usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_data_put()

Mohammad Shahid (1):
      USB: legousbtower: use stream_open for stream semantics

Myeonghun Pak (3):
      usb: ehci-platform: Disable controller wakeup on removal
      usb: ohci-platform: Disable controller wakeup on removal
      usb: ohci-exynos: Disable controller wakeup on removal

Neil Armstrong (1):
      dt-bindings: usb: qcom,pmic-typec: document PM8550B

Nicholas Velten (1):
      usb: gadget: u_ether: refuse to re-register a failed net_device

Niklas Neronin (1):
      usb: xhci: simplify xhci_get_input_control_ctx()

Nikolay Kulikov (1):
      usb: gadget: u_ether: replace memcpy() with ether_addr_copy() for MAC

Oliver Neukum (3):
      usb: usbip: stub_rx: remove outdated comment
      usb: uas: do not leak error codes from usb_alloc_streams()
      usb: host: xhci: xhci_alloc_dev() needs to use GFP_NOIO

Olivier Kaloudoff (1):
      usb: uas: validate status URB length before parsing the IU

Orgad Shaneh (1):
      usb: octeon-hcd: fix the kernel-doc of struct octeon_hcd

Palla Raghunath (2):
      usb: phy: don't overwrite a device_type the bus already set
      usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_free_inst()

Paul Menzel (1):
      usb: typec: ucsi: Ignore PD capabilities not starting with vSafe5V

Peng Fan (2):
      usb: use assign_bit() where applicable
      usb: phy: Convert to subsys_platform_driver()

Pengfei Lv (1):
      usb: core: hub: Re-guess ep0 maxpacket size after reset

Pengpeng Hou (1):
      usb: chipidea: use IS_REACHABLE() for CONFIG_USB_OTG_FSM guards

Philipp Stanner (1):
      usb: gadget: f_fs: Remove deprecated dma_fence->ops

Piotr Kubik (1):
      USB: cdc-acm: restore the line coding after a reset-resume

Piyus Kedia (2):
      usb: gadget: u_os_desc: fix heap overflow in usb_ext_prop_put_name()
      usb: gadget: configfs: treat UNICODE_MULTI properties as Unicode

Praneeth Balasubramanian (1):
      usb: gadget: pxa27x_udc: Keep ep->lock while queueing on ep0

Prasanth R (1):
      usb: chipidea: ci_hdrc_imx: link to usbmisc to fix NULL deref on unbind

Prashanth K (1):
      usb: dwc3: qcom: check for hcd in dwc3_qcom_read_usb2_speed

Radhey Shyam Pandey (4):
      usb: dwc3: xilinx: use device_get_match_data() in probe
      usb: host: ehci-xilinx-of: remove the driver
      dt-bindings: xilinx: Remove description for USB host controller
      usb: dwc3: skip extcon lookup for fixed-role mode

Ramon Jesus Miranda (1):
      usb: typec: mux: ps883x: Clear the connection status after power-up

Randy Dunlap (1):
      USB: ohci: ohci_pdriver.h: fix missing kernel-doc comments

Roman Vivchar (3):
      dt-bindings: usb: mtu3: add mt6595
      usb: mtu3: add SoC platform data for FIFO quirk handling
      usb: mtu3: add mt6595 support

Rosen Penev (3):
      USB: bcma: defer probe until USB3 is ready
      USB: bcma: add regulator support
      usb: xhci-plat: mvebu: restore MBus windows on resume

Rudi Heitbaum (1):
      usb: onboard_dev: add the Rockchip rk1808

Ryan Brue (1):
      usb: mtu3: fix system suspend in gadget mode after soft disconnect

Sang-Hoon Choi (1):
      usb: common: usb-conn-gpio: manage connector ID with devres

Sasha Finkelstein (1):
      dt-bindings: usb: tps6598x: Add sn201202x/ACE3

Sasha Levin (3):
      tools: usb: ffs-test: return the number of bytes written in pipe mode
      tools: usb: ffs-test: read the descriptor counts with unaligned accesses
      phy: qcom: uniphy-pcie-28lp: Rename the PHY type enum values

Sebastian Andrzej Siewior (1):
      usb: udc: Make tracing aware that usb_ep_alloc_request() can return NULL

Sebastian Reichel (6):
      phy: rockchip: usbdp: Track PHY power state
      phy: rockchip: usbdp: Add reset hook support for dwc3
      usb: dwc3: rockchip: introduce glue driver
      usb: dwc3: core: add post PHY registration hook for platform glue
      usb: dwc3: core: only access GUSB3PIPECTL under lock
      usb: dwc3: rockchip: add USBDP PHY reset quirk

Selvarasu Ganesan (3):
      dt-bindings: usb: Add Samsung Exynos8855 DWC3 controller
      usb: dwc3: Add Exynos8855 to the generic platform driver
      usb: core: don't skip system resume for an already suspended device

Seungjin Bae (2):
      usb: typec: ucsi: reject GET_PDOS responses longer than requested
      usb: typec: ucsi: Use the Swap to DFP/UFP bits for the data role capability

Shawn Guo (2):
      dt-bindings: usb: Add onsemi FUSB15201 Type-C and PD controller
      usb: typec: Add onsemi FUSB15201 driver

Shuangpeng Bai (2):
      usb: isp1760: fix use-after-free when kmem cache setup fails
      usb: gadget: f_fs: fix use-after-free in ffs_func_unbind

Shunbo Shi (22):
      usb: atm: fix a few spelling mistakes in comments
      usb: cdns3: fix a few spelling mistakes in comments
      usb: chipidea: fix a few spelling mistakes in comments
      usb: class: fix a few spelling mistakes in comments
      usb: common: fix a few spelling mistakes in comments
      usb: core: fix a few spelling mistakes in comments
      usb: dwc2: fix a few spelling mistakes in comments
      usb: dwc3: fix a few spelling mistakes in comments
      usb: fotg210: fix a few spelling mistakes in comments
      usb: gadget: fix a few spelling mistakes in comments
      usb: host: fix a few spelling mistakes in comments
      usb: image: fix a few spelling mistakes in comments
      usb: isp1760: fix a few spelling mistakes in comments
      usb: misc: fix a few spelling mistakes in comments
      usb: musb: fix a few spelling mistakes in comments
      usb: phy: fix a few spelling mistakes in comments
      usb: renesas_usbhs: fix a few spelling mistakes in comments
      usb: roles: fix a few spelling mistakes in comments
      usb: serial: fix a few spelling mistakes in comments
      usb: storage: fix a few spelling mistakes in comments
      usb: typec: fix a few spelling mistakes in comments
      usb: usbip: fix a few spelling mistakes in comments

Siqi Chen (1):
      usb: misc: onboard_usb_dev: check i2c_transfer() return values

Slawomir Stepien (6):
      usb: gadget: legacy: remove the tcm_usb_gadget (g_target) driver
      usb: gadget: f_tcm: drop dependent-module support
      usb: gadget: f_tcm: call attach/detach directly instead of through callbacks
      usb: gadget: f_tcm: don't hold dep_lock across unregister_gadget_item()
      usb: gadget: f_tcm: detach gadget when dropping an enabled TPG
      usb: gadget: f_tcm: take the TPG in tcm_bind() instead of tcm_alloc()

Subasri S (3):
      usb: typec: Use %pe to print error pointers
      usb: chipidea: Use %pe to print error pointers
      usb: misc: Use %pe to print error pointers

Sven Peter (2):
      thunderbolt: Drop the DP tunnel activation callback data
      usb: typec: tbt: Correct swapped TBT adapter type values

Svyatoslav Ryhel (2):
      usb: misc: onboard_usb_dev: Add Chicony USB2.0 HD UVC WebCam support
      usb: misc: onboard_usb_dev: Add USBest Technology SiS HID Touch Controller support

Tang Bin (1):
      USB: ohci-spear: check clk_prepare_enable in probe

Thinh Nguyen (6):
      usb: dwc3: Group glue-overridable properties in struct dwc3
      usb: dwc3: Move sysdev selection and clamp out of dwc3_get_properties()
      usb: dwc3: Remove duplicate skip_phy_init kernel-doc
      usb: dwc3: Sync xhci wakeup setting in pm_prepare()
      usb: dwc3: Don't overwrite the user's system wakeup setting
      usb: dwc3: Allow glue drivers to override all dwc3_properties

Thomas Weiﬂschuh (1):
      usb: Constify struct configfs_attribute pointers

Thorsten Blum (1):
      USB: serial: console: use isdigit() in usb_console_setup()

Tian Xuechen (1):
      usb: cdnsp: Fix potential ring leak on stream allocation failure

Timo Joannin (2):
      usb: gadget: uvc: remove su_mutex from configfs _show/_store callbacks
      usb: cdc-wdm: fix double submission of URB

Tristan Madani (1):
      usb: gadget: f_uac1_legacy: fix copy_buf lifetime on queue handoff and free

Umang Jain (1):
      usb: early: xhci-dbc: Handle out of bounds xhci-xdbc capability

Val Packett (1):
      dt-bindings: usb: fsa4480: Add an optional audio port/endpoint

Varadarajan Narayanan (1):
      dt-bindings: usb: qcom,snps-dwc3: Add IPQ9650 compatible

Vasileios Almpanis (1):
      ihex: Fix 16 bit truncation in ihex_binrec_size()

Vineet Thakran (8):
      usb: gadget: f_uac2: use per-instance feature unit IDs in control requests
      usb: gadget: f_uac2: serialize bind with a mutex
      usb: gadget: f_uac2: fix feature unit descriptor leak
      usb: gadget: f_uac1: use per-instance feature unit IDs in control requests
      usb: gadget: f_uac1: serialize bind with a mutex
      usb: gadget: f_uac1: fix feature unit and AC header descriptor leak
      usb: gadget: f_hid: free a pending SET_REPORT buffer on bind
      usb: gadget: f_ncm: reject a max_segment_size too small for an Ethernet header

Vinicius Pedrosa (1):
      usb: typec: tcpci_rt1711h: unmask alerts before registering the port

Vladimir Oltean (3):
      usb: add missing headers transitively included by <linux/phy/phy.h>
      usb: host: tegra: avoid direct dereference of phy->dev.of_node
      usb: gadget: tegra-xudc: avoid direct dereference of phy->dev.of_node

Vladyslav Tymoshchuk (1):
      usb: dwc3: Notify the glue of role changes from the mode switch work

Wang Haoran (1):
      usb: gadget: udc-xilinx: guard EP0 dequeue against empty queue

Wanhui Fu (4):
      usb: gadget: fsl_udc: Fix incorrect freeing of DMA queue heads
      usb: gadget: fsl_udc: Fix gadget lifetime and probe resource leaks
      usb: gadget: fsl_udc: Register IRQ after allocating controller resources
      usb: gadget: f_tcm: Free data buffer on read queue failure

Wentao Liang (1):
      usb: musb: ux500: Fix potential transceiver leak in ux500_musb_init()

Wesley Cheng (1):
      usb: xhci: sideband: fix ring sg table for sub-page TRB segments

William A. Kennington III (1):
      usb: ehci: skip companion handoff when no companion exists

Xiangwu Lai (2):
      usb: gadget: udc: bcm63xx: Propagate iudma_init() error code
      usb: r8a66597-hcd: Fix clock leak and unchecked clk_prepare_enable()

Xinsheng Zhu (1):
      usb: gadget: f_rndis: prevent double-free of OS descriptor table

Xu Rao (1):
      usb: cdnsp: fix NULL pointer dereference during system resume

Xu Yang (7):
      usb: gadget: uvc: replace mutex lock/unlock with scoped_guard in uvc_function_bind()
      usb: gadget: uvc: refactor video cleanup into uvcg_video_deinit()
      usb: chipidea: otg: fix invalid role name print when no current role
      usb: typec: pd: mark usb_power_delivery sysfs devices as PM not required
      usb: chipidea: otg: avoid workqueue resource leak if otg fsm init fail
      usb: typec: tcpm: advance vdm_discovery_state on Discover Identity Not_Supported
      usb: chipidea: stop asynchronous work before destroying roles

Xuntao Chi (1):
      usb-storage: add MAX_SECTORS_64 quirk for 14cd:1212

Yang Siyuan (1):
      usb: phy: generic: request the vbus supply only when it is described

Yehyeong Lee (3):
      usb: gadget: f_tcm: zero the CBW buffer the status path sends
      usb: gadget: f_tcm: reject a short write data-out transfer
      usb: gadget: f_tcm: clear the scatter list when reusing the BOT status request

Yongchao Wu (2):
      usb: cdns3: gadget: fix missing ZLP for ep0 data transfer
      usb: cdns3: restore fast OTG timings on power-lost resume

Yuming Hu (1):
      USB: dwc2: shut down the wakeup timer before removing the HCD

Zain Aboobacker (1):
      usb: ohci-sa1111: remove unused dump_hci_status() debug helper

Zhijian Han (1):
      usb: host: octeon-hcd: fix kernel-doc comments

Zhu Jun (1):
      tools: usb: p9_fwd: Send complete requests to the TCP server

Ziheng Wei (2):
      usb: gadget: m66592-udc: recheck ep->queue after reacquiring lock
      usb: gadget: r8a66597-udc: recheck ep->queue after reacquiring lock

Zongmin Zhou (1):
      usb: host: sl811_cs: fix memory leak on probe failure

Zuo An (1):
      docs: ABI: sysfs-bus-usb: fix typo in path to interface file

bui duc phuc (1):
      usb: phy: Remove redundant OOM message

longlong yan (1):
      tools: usb: ffs-test: fix pthread_join return value check

 Documentation/ABI/stable/sysfs-bus-usb             |    2 +-
 .../ABI/testing/configfs-thunderbolt_stream        |   98 +-
 Documentation/ABI/testing/configfs-usb-gadget-hid  |    8 +
 Documentation/ABI/testing/configfs-usb-gadget-uac2 |   18 +-
 Documentation/ABI/testing/sysfs-bus-thunderbolt    |   63 +-
 Documentation/ABI/testing/sysfs-driver-eud         |   19 +
 Documentation/admin-guide/thunderbolt.rst          |  119 ++
 .../bindings/connector/usb-connector.yaml          |   12 +
 .../devicetree/bindings/net/asix,ax88178.yaml      |   10 +-
 .../devicetree/bindings/soc/qcom/qcom,eud.yaml     |  138 +-
 .../bindings/usb/amlogic,meson-g12a-usb-ctrl.yaml  |   26 +-
 .../devicetree/bindings/usb/apple,sn201202x.yaml   |   78 +
 .../devicetree/bindings/usb/ci-hdrc-usb2.yaml      |    1 +
 .../devicetree/bindings/usb/cypress,cypd4226.yaml  |   78 +-
 Documentation/devicetree/bindings/usb/dwc2.yaml    |    1 +
 .../devicetree/bindings/usb/fcs,fsa4480.yaml       |   94 +-
 .../devicetree/bindings/usb/generic-ehci.yaml      |    3 +
 .../devicetree/bindings/usb/generic-ohci.yaml      |    3 +
 .../devicetree/bindings/usb/genesys,gl850g.yaml    |    4 +
 .../devicetree/bindings/usb/hynetek,husb320.yaml   |  171 +++
 .../devicetree/bindings/usb/ite,it8851.yaml        |  175 +++
 .../devicetree/bindings/usb/jmicron,jms581.yaml    |   55 +
 .../devicetree/bindings/usb/maxim,max33359.yaml    |    1 +
 .../devicetree/bindings/usb/mediatek,mtu3.yaml     |    6 +-
 .../devicetree/bindings/usb/microchip,usb2514.yaml |    1 +
 .../devicetree/bindings/usb/nvidia,tegra-xudc.yaml |   38 +-
 .../bindings/usb/nvidia,tegra234-xusb.yaml         |   57 +
 .../devicetree/bindings/usb/onnn,fusb15201.yaml    |  152 ++
 .../devicetree/bindings/usb/prolific,pl2775.yaml   |   51 +
 .../devicetree/bindings/usb/qcom,pmic-typec.yaml   |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 .../devicetree/bindings/usb/realtek,rts5453h.yaml  |   70 +
 .../bindings/usb/renesas,rcar-gen5-dwc3.yaml       |   76 +
 .../bindings/usb/samsung,exynos-dwc3.yaml          |    4 +-
 .../bindings/usb/samsung,exynos8855-dwc3.yaml      |   71 +
 .../devicetree/bindings/usb/snps,dwc3.yaml         |    1 +
 .../devicetree/bindings/usb/ti,tusb1046.yaml       |    5 +
 .../devicetree/bindings/usb/ti,usb8041.yaml        |    6 +-
 .../devicetree/bindings/usb/vialab,vl817.yaml      |    4 +-
 .../bindings/usb/xiaomi,elish-keyboard-mcu.yaml    |   55 +
 Documentation/devicetree/bindings/xilinx.txt       |   12 -
 Documentation/usb/gadget-testing.rst               |   20 +-
 Documentation/usb/gadget_uvc.rst                   |   12 +-
 MAINTAINERS                                        |   24 +
 drivers/bluetooth/btusb_main.c                     |   55 +-
 drivers/media/common/uvc.c                         |    4 +
 drivers/media/usb/uvc/uvc_v4l2.c                   |    1 +
 drivers/net/wireless/virtual/mac80211_hwsim_main.c |    2 +
 drivers/phy/phy-snps-eusb2.c                       |    2 +
 drivers/phy/qualcomm/phy-qcom-m31-eusb2.c          |    2 +
 drivers/phy/qualcomm/phy-qcom-uniphy-pcie-28lp.c   |   10 +-
 drivers/phy/rockchip/phy-rockchip-usbdp.c          |   82 +-
 drivers/platform/arm64/huawei-gaokun-ec.c          |   16 +-
 drivers/platform/chrome/cros_ec_typec.c            |    2 +-
 drivers/soc/qcom/pmic_glink_altmode.c              |    2 +-
 drivers/thunderbolt/Makefile                       |    2 +-
 drivers/thunderbolt/credits.c                      |  685 +++++++++
 drivers/thunderbolt/ctl.c                          |    4 +-
 drivers/thunderbolt/debugfs.c                      |   45 +-
 drivers/thunderbolt/domain.c                       |  109 +-
 drivers/thunderbolt/icm.c                          |   49 +-
 drivers/thunderbolt/nhi.c                          |   62 +-
 drivers/thunderbolt/path.c                         |   97 +-
 drivers/thunderbolt/stream.c                       |  971 +++++++++++-
 drivers/thunderbolt/switch.c                       |  437 ++++--
 drivers/thunderbolt/tb.c                           |  351 +++--
 drivers/thunderbolt/tb.h                           |  229 ++-
 drivers/thunderbolt/tb_regs.h                      |    4 +-
 drivers/thunderbolt/test.c                         | 1622 ++++++++++++++++++--
 drivers/thunderbolt/tunnel.c                       |  707 ++++-----
 drivers/thunderbolt/tunnel.h                       |   31 +-
 drivers/thunderbolt/usb4.c                         |   28 +-
 drivers/thunderbolt/xdomain.c                      |  163 +-
 drivers/usb/atm/ueagle-atm.c                       |    2 +-
 drivers/usb/atm/usbatm.c                           |    4 +-
 drivers/usb/c67x00/c67x00-ll-hpi.c                 |   10 +-
 drivers/usb/c67x00/c67x00-sched.c                  |    2 +-
 drivers/usb/cdns3/cdns3-ep0.c                      |    7 +-
 drivers/usb/cdns3/cdns3-gadget.c                   |    6 +-
 drivers/usb/cdns3/cdnsp-gadget.c                   |    3 -
 drivers/usb/cdns3/cdnsp-mem.c                      |    6 +-
 drivers/usb/cdns3/core.c                           |   11 +-
 drivers/usb/cdns3/drd.c                            |   19 +-
 drivers/usb/cdns3/drd.h                            |    6 +-
 drivers/usb/chipidea/ci.h                          |    4 +-
 drivers/usb/chipidea/ci_hdrc_imx.c                 |   19 +-
 drivers/usb/chipidea/ci_hdrc_msm.c                 |    2 +-
 drivers/usb/chipidea/ci_hdrc_usb2.c                |   59 +-
 drivers/usb/chipidea/core.c                        |   45 +-
 drivers/usb/chipidea/otg.c                         |   41 +-
 drivers/usb/chipidea/otg_fsm.h                     |    2 +-
 drivers/usb/chipidea/udc.c                         |   78 +-
 drivers/usb/class/cdc-acm.c                        |   42 +-
 drivers/usb/class/cdc-wdm.c                        |   16 +-
 drivers/usb/common/common.c                        |    2 +-
 drivers/usb/common/usb-conn-gpio.c                 |   34 +-
 drivers/usb/core/devio.c                           |   23 +-
 drivers/usb/core/driver.c                          |  110 +-
 drivers/usb/core/hcd-pci.c                         |    8 +-
 drivers/usb/core/hcd.c                             |    6 +-
 drivers/usb/core/hub.c                             |   95 +-
 drivers/usb/core/message.c                         |   59 +-
 drivers/usb/core/port.c                            |    7 +-
 drivers/usb/core/quirks.c                          |    6 +
 drivers/usb/core/sysfs.c                           |    5 +-
 drivers/usb/core/urb.c                             |   15 +-
 drivers/usb/core/usb-acpi.c                        |  142 ++
 drivers/usb/core/usb.h                             |    8 +
 drivers/usb/dwc2/core.c                            |    4 +-
 drivers/usb/dwc2/core.h                            |    8 +-
 drivers/usb/dwc2/core_intr.c                       |   15 +-
 drivers/usb/dwc2/gadget.c                          |   21 +-
 drivers/usb/dwc2/hcd.c                             |   10 +-
 drivers/usb/dwc2/hcd.h                             |    2 +-
 drivers/usb/dwc2/hcd_ddma.c                        |    2 +-
 drivers/usb/dwc2/hcd_queue.c                       |    2 +-
 drivers/usb/dwc2/params.c                          |   12 +
 drivers/usb/dwc2/pci.c                             |    3 +-
 drivers/usb/dwc3/Kconfig                           |   12 +
 drivers/usb/dwc3/Makefile                          |    1 +
 drivers/usb/dwc3/core.c                            |  202 ++-
 drivers/usb/dwc3/core.h                            |  185 ++-
 drivers/usb/dwc3/drd.c                             |    6 +-
 drivers/usb/dwc3/dwc3-apple.c                      |    5 +-
 drivers/usb/dwc3/dwc3-generic-plat.c               |   67 +-
 drivers/usb/dwc3/dwc3-google.c                     |    1 -
 drivers/usb/dwc3/dwc3-imx.c                        |   10 +-
 drivers/usb/dwc3/dwc3-keystone.c                   |   20 +-
 drivers/usb/dwc3/dwc3-meson-g12a.c                 |    5 +
 drivers/usb/dwc3/dwc3-qcom-legacy.c                |   16 +-
 drivers/usb/dwc3/dwc3-qcom.c                       |  172 ++-
 drivers/usb/dwc3/dwc3-rockchip.c                   |  249 +++
 drivers/usb/dwc3/dwc3-xilinx.c                     |    8 +-
 drivers/usb/dwc3/gadget.c                          |   11 +-
 drivers/usb/dwc3/glue.h                            |   25 +-
 drivers/usb/dwc3/host.c                            |   31 +-
 drivers/usb/dwc3/trace.c                           |    3 +
 drivers/usb/early/xhci-dbc.c                       |   99 +-
 drivers/usb/early/xhci-dbc.h                       |    2 +
 drivers/usb/fotg210/fotg210-udc.h                  |    2 +-
 drivers/usb/gadget/Kconfig                         |    1 -
 drivers/usb/gadget/composite.c                     |   37 +-
 drivers/usb/gadget/configfs.c                      |   91 +-
 drivers/usb/gadget/epautoconf.c                    |    2 +-
 drivers/usb/gadget/function/f_acm.c                |    4 +-
 drivers/usb/gadget/function/f_ecm.c                |    4 +-
 drivers/usb/gadget/function/f_eem.c                |    4 +-
 drivers/usb/gadget/function/f_fs.c                 |   42 +-
 drivers/usb/gadget/function/f_hid.c                |  152 +-
 drivers/usb/gadget/function/f_loopback.c           |    4 +-
 drivers/usb/gadget/function/f_mass_storage.c       |   11 +-
 drivers/usb/gadget/function/f_midi.c               |    9 +-
 drivers/usb/gadget/function/f_midi2.c              |   32 +-
 drivers/usb/gadget/function/f_ncm.c                |   38 +-
 drivers/usb/gadget/function/f_obex.c               |    4 +-
 drivers/usb/gadget/function/f_phonet.c             |    4 +-
 drivers/usb/gadget/function/f_printer.c            |    9 +-
 drivers/usb/gadget/function/f_rndis.c              |    5 +-
 drivers/usb/gadget/function/f_serial.c             |    4 +-
 drivers/usb/gadget/function/f_sourcesink.c         |    4 +-
 drivers/usb/gadget/function/f_subset.c             |    4 +-
 drivers/usb/gadget/function/f_tcm.c                |  135 +-
 drivers/usb/gadget/function/f_uac1.c               |  133 +-
 drivers/usb/gadget/function/f_uac1_legacy.c        |   19 +-
 drivers/usb/gadget/function/f_uac2.c               |  181 ++-
 drivers/usb/gadget/function/f_uvc.c                |   93 +-
 drivers/usb/gadget/function/ndis.h                 |    2 +-
 drivers/usb/gadget/function/rndis.c                |    2 +-
 drivers/usb/gadget/function/storage_common.c       |    2 +-
 drivers/usb/gadget/function/tcm.h                  |    1 +
 drivers/usb/gadget/function/u_audio.c              |   34 +-
 drivers/usb/gadget/function/u_audio.h              |    4 +-
 drivers/usb/gadget/function/u_ether.c              |   12 +-
 drivers/usb/gadget/function/u_hid.h                |    4 +-
 drivers/usb/gadget/function/u_serial.c             |   18 +-
 drivers/usb/gadget/function/u_tcm.h                |   26 +-
 drivers/usb/gadget/function/u_uac2.h               |    4 +
 drivers/usb/gadget/function/uvc.h                  |    4 +
 drivers/usb/gadget/function/uvc_configfs.c         |  370 ++---
 drivers/usb/gadget/function/uvc_queue.c            |   19 +-
 drivers/usb/gadget/function/uvc_queue.h            |    3 +
 drivers/usb/gadget/function/uvc_v4l2.c             |    8 +-
 drivers/usb/gadget/function/uvc_video.c            |  119 +-
 drivers/usb/gadget/function/uvc_video.h            |    1 +
 drivers/usb/gadget/legacy/Kconfig                  |   12 -
 drivers/usb/gadget/legacy/Makefile                 |    2 -
 drivers/usb/gadget/legacy/inode.c                  |   15 +-
 drivers/usb/gadget/legacy/serial.c                 |    3 +
 drivers/usb/gadget/legacy/tcm_usb_gadget.c         |  173 ---
 drivers/usb/gadget/legacy/zero.c                   |    4 +-
 drivers/usb/gadget/u_os_desc.h                     |    7 +-
 drivers/usb/gadget/udc/aspeed-vhub/ep0.c           |    2 +-
 drivers/usb/gadget/udc/aspeed-vhub/hub.c           |    2 +-
 drivers/usb/gadget/udc/aspeed_udc.c                |    2 +
 drivers/usb/gadget/udc/bcm63xx_udc.c               |   20 +-
 drivers/usb/gadget/udc/bdc/bdc.h                   |    6 +-
 drivers/usb/gadget/udc/bdc/bdc_cmd.c               |    2 +-
 drivers/usb/gadget/udc/bdc/bdc_core.c              |    4 +-
 drivers/usb/gadget/udc/bdc/bdc_ep.c                |   13 +-
 drivers/usb/gadget/udc/cdns2/cdns2-ep0.c           |    4 +-
 drivers/usb/gadget/udc/cdns2/cdns2-gadget.h        |    4 +-
 drivers/usb/gadget/udc/core.c                      |   17 +-
 drivers/usb/gadget/udc/fsl_qe_udc.h                |    4 +-
 drivers/usb/gadget/udc/fsl_udc_core.c              |  112 +-
 drivers/usb/gadget/udc/gr_udc.c                    |    2 +-
 drivers/usb/gadget/udc/lpc32xx_udc.c               |    2 +-
 drivers/usb/gadget/udc/m66592-udc.c                |    4 +-
 drivers/usb/gadget/udc/net2280.c                   |    4 +-
 drivers/usb/gadget/udc/pch_udc.c                   |   29 +-
 drivers/usb/gadget/udc/pxa25x_udc.c                |   94 +-
 drivers/usb/gadget/udc/pxa25x_udc.h                |    1 +
 drivers/usb/gadget/udc/pxa27x_udc.c                |   21 +-
 drivers/usb/gadget/udc/r8a66597-udc.c              |    4 +-
 drivers/usb/gadget/udc/renesas_usb3.c              |   12 +-
 drivers/usb/gadget/udc/renesas_usbf.c              |    4 +-
 drivers/usb/gadget/udc/snps_udc_core.c             |    6 +-
 drivers/usb/gadget/udc/snps_udc_plat.c             |    2 +-
 drivers/usb/gadget/udc/tegra-xudc.c                |  391 +++--
 drivers/usb/gadget/udc/trace.h                     |   18 +-
 drivers/usb/gadget/udc/udc-xilinx.c                |   13 +-
 drivers/usb/gadget/usbstring.c                     |    2 +-
 drivers/usb/host/Kconfig                           |   11 -
 drivers/usb/host/bcma-hcd.c                        |   45 +-
 drivers/usb/host/ehci-atmel.c                      |    2 +-
 drivers/usb/host/ehci-brcm.c                       |    2 +-
 drivers/usb/host/ehci-hcd.c                        |   58 +-
 drivers/usb/host/ehci-hub.c                        |   20 +-
 drivers/usb/host/ehci-pci.c                        |   22 +-
 drivers/usb/host/ehci-platform.c                   |    1 +
 drivers/usb/host/ehci-sched.c                      |    6 +-
 drivers/usb/host/ehci-sysfs.c                      |   11 +-
 drivers/usb/host/ehci-xilinx-of.c                  |  229 ---
 drivers/usb/host/ehci.h                            |    2 +
 drivers/usb/host/fhci-q.c                          |    2 +-
 drivers/usb/host/fhci-tds.c                        |    8 +-
 drivers/usb/host/octeon-hcd.c                      |  208 ++-
 drivers/usb/host/ohci-exynos.c                     |    1 +
 drivers/usb/host/ohci-hub.c                        |    7 +-
 drivers/usb/host/ohci-platform.c                   |    1 +
 drivers/usb/host/ohci-q.c                          |    2 +-
 drivers/usb/host/ohci-sa1111.c                     |   16 +-
 drivers/usb/host/ohci-spear.c                      |    4 +-
 drivers/usb/host/oxu210hp-hcd.c                    |    2 +-
 drivers/usb/host/pci-quirks.c                      |   13 +-
 drivers/usb/host/r8a66597-hcd.c                    |    6 +-
 drivers/usb/host/r8a66597.h                        |   11 +-
 drivers/usb/host/sl811_cs.c                        |    7 +-
 drivers/usb/host/uhci-hcd.c                        |    6 +-
 drivers/usb/host/uhci-platform.c                   |    2 +-
 drivers/usb/host/uhci-q.c                          |    2 +-
 drivers/usb/host/xhci-dbgcap.c                     |    1 +
 drivers/usb/host/xhci-dbgcap.h                     |    2 +-
 drivers/usb/host/xhci-debugfs.c                    |   11 +-
 drivers/usb/host/xhci-debugfs.h                    |    2 +
 drivers/usb/host/xhci-ext-caps.h                   |   18 +-
 drivers/usb/host/xhci-hub.c                        |   44 -
 drivers/usb/host/xhci-mem.c                        |   29 +-
 drivers/usb/host/xhci-mtk.c                        |   12 +-
 drivers/usb/host/xhci-mtk.h                        |    2 +-
 drivers/usb/host/xhci-pci.c                        |   46 +
 drivers/usb/host/xhci-plat.c                       |   19 +
 drivers/usb/host/xhci-plat.h                       |    2 +
 drivers/usb/host/xhci-port.h                       |    7 +-
 drivers/usb/host/xhci-rcar.c                       |    2 +-
 drivers/usb/host/xhci-ring.c                       |   12 +-
 drivers/usb/host/xhci-sideband.c                   |   88 +-
 drivers/usb/host/xhci-tegra.c                      |  183 ++-
 drivers/usb/host/xhci.c                            |  166 +-
 drivers/usb/host/xhci.h                            |    9 +-
 drivers/usb/image/mdc800.c                         |   17 +-
 drivers/usb/image/microtek.c                       |    3 +-
 drivers/usb/isp1760/isp1760-if.c                   |    6 +-
 drivers/usb/misc/emi26.c                           |    2 +-
 drivers/usb/misc/emi62.c                           |    2 +-
 drivers/usb/misc/iowarrior.c                       |    2 +-
 drivers/usb/misc/ldusb.c                           |    2 +-
 drivers/usb/misc/legousbtower.c                    |    2 +-
 drivers/usb/misc/onboard_usb_dev.c                 |   53 +-
 drivers/usb/misc/onboard_usb_dev.h                 |   65 +-
 drivers/usb/misc/qcom_eud.c                        |  427 +++++-
 drivers/usb/misc/sisusbvga/sisusb_tables.h         |  688 ---------
 drivers/usb/misc/sisusbvga/sisusbvga.c             |  106 +-
 drivers/usb/misc/usb3503.c                         |    3 +-
 drivers/usb/misc/usbio.c                           |   28 +-
 drivers/usb/misc/usbtest.c                         |    2 +-
 drivers/usb/mtu3/mtu3.h                            |   10 +
 drivers/usb/mtu3/mtu3_core.c                       |    6 +-
 drivers/usb/mtu3/mtu3_gadget.c                     |    8 +-
 drivers/usb/mtu3/mtu3_host.c                       |   10 +
 drivers/usb/mtu3/mtu3_plat.c                       |   13 +-
 drivers/usb/musb/mediatek.c                        |   20 +-
 drivers/usb/musb/mpfs.c                            |   18 +-
 drivers/usb/musb/musb_core.c                       |    3 +
 drivers/usb/musb/musb_cppi41.c                     |   11 +-
 drivers/usb/musb/musb_dsps.c                       |   13 +-
 drivers/usb/musb/musb_gadget.c                     |  134 +-
 drivers/usb/musb/musb_gadget.h                     |   11 +-
 drivers/usb/musb/musb_host.c                       |    5 +-
 drivers/usb/musb/sunxi.c                           |    5 +-
 drivers/usb/musb/tusb6010.c                        |    2 +-
 drivers/usb/musb/tusb6010_omap.c                   |    3 +-
 drivers/usb/musb/ux500.c                           |    3 +-
 drivers/usb/musb/ux500_dma.c                       |    5 +-
 drivers/usb/phy/phy-ab8500-usb.c                   |   13 +-
 drivers/usb/phy/phy-fsl-usb.c                      |    4 +-
 drivers/usb/phy/phy-generic.c                      |   25 +-
 drivers/usb/phy/phy-mv-usb.h                       |  160 --
 drivers/usb/phy/phy-twl6030-usb.c                  |   13 +-
 drivers/usb/phy/phy.c                              |   14 +-
 drivers/usb/renesas_usbhs/fifo.c                   |    5 +-
 drivers/usb/renesas_usbhs/mod_gadget.c             |    2 +-
 drivers/usb/renesas_usbhs/mod_host.c               |    6 +-
 drivers/usb/roles/class.c                          |   20 +-
 drivers/usb/serial/console.c                       |    3 +-
 drivers/usb/serial/cp210x.c                        |    1 +
 drivers/usb/serial/cypress_m8.c                    |    2 +-
 drivers/usb/serial/f81534.c                        |    8 +-
 drivers/usb/serial/garmin_gps.c                    |    1 +
 drivers/usb/serial/io_edgeport.c                   |  183 +--
 drivers/usb/serial/mos7720.c                       |    2 +-
 drivers/usb/serial/oti6858.c                       |   21 +-
 drivers/usb/serial/sierra.c                        |    2 +
 drivers/usb/serial/usb-serial.c                    |    6 +-
 drivers/usb/serial/usb_wwan.c                      |    9 +-
 drivers/usb/serial/visor.c                         |    3 +
 drivers/usb/serial/visor.h                         |    3 +
 drivers/usb/storage/alauda.c                       |   10 +-
 drivers/usb/storage/ene_ub6250.c                   |   20 +-
 drivers/usb/storage/sddr09.c                       |    2 +-
 drivers/usb/storage/shuttle_usbat.c                |   12 +-
 drivers/usb/storage/uas-detect.h                   |   13 +
 drivers/usb/storage/uas.c                          |   58 +-
 drivers/usb/storage/unusual_devs.h                 |   10 +
 drivers/usb/typec/Kconfig                          |   42 +
 drivers/usb/typec/Makefile                         |    3 +
 drivers/usb/typec/altmodes/displayport.c           |   18 +-
 drivers/usb/typec/cix_pd.c                         |  766 +++++++++
 drivers/usb/typec/class.c                          |    7 +-
 drivers/usb/typec/fusb15201.c                      |  586 +++++++
 drivers/usb/typec/hd3ss3220.c                      |   42 +-
 drivers/usb/typec/husb320.c                        | 1177 ++++++++++++++
 drivers/usb/typec/mux/fsa4480.c                    |   57 +-
 drivers/usb/typec/mux/intel_pmc_mux.c              |    2 +-
 drivers/usb/typec/mux/pi3usb30532.c                |    6 +-
 drivers/usb/typec/mux/ps883x.c                     |   42 +-
 drivers/usb/typec/mux/tusb1046.c                   |   13 +
 drivers/usb/typec/pd.c                             |    3 +
 drivers/usb/typec/rt1719.c                         |   11 +-
 drivers/usb/typec/tcpm/fusb302.c                   |  160 +-
 drivers/usb/typec/tcpm/fusb302_reg.h               |   10 +
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |    2 +
 drivers/usb/typec/tcpm/tcpci.c                     |  102 +-
 drivers/usb/typec/tcpm/tcpci_maxim.h               |    8 +
 drivers/usb/typec/tcpm/tcpci_maxim_core.c          |   91 +-
 drivers/usb/typec/tcpm/tcpci_rt1711h.c             |   15 +-
 drivers/usb/typec/tcpm/tcpm.c                      |  116 +-
 drivers/usb/typec/tipd/core.c                      |   55 +-
 drivers/usb/typec/ucsi/Kconfig                     |   14 +
 drivers/usb/typec/ucsi/Makefile                    |    1 +
 drivers/usb/typec/ucsi/cros_ec_ucsi.c              |    4 +-
 drivers/usb/typec/ucsi/displayport.c               |    2 +-
 drivers/usb/typec/ucsi/psy.c                       |    2 +-
 drivers/usb/typec/ucsi/ucsi.c                      |   55 +-
 drivers/usb/typec/ucsi/ucsi.h                      |    6 +-
 drivers/usb/typec/ucsi/ucsi_ccg.c                  |   32 +
 drivers/usb/typec/ucsi/ucsi_glink.c                |    2 +-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c        |  146 +-
 drivers/usb/typec/ucsi/ucsi_itepd.c                |  767 +++++++++
 drivers/usb/typec/wusb3801.c                       |    4 +-
 drivers/usb/usbip/stub.h                           |    2 +-
 drivers/usb/usbip/stub_rx.c                        |    1 -
 include/dt-bindings/phy/phy.h                      |    1 +
 include/linux/ihex.h                               |    2 +-
 include/linux/phy/phy.h                            |   27 +
 include/linux/phy/rockchip-usbdp.h                 |   31 +
 include/linux/platform_data/huawei-gaokun-ec.h     |    4 +-
 include/linux/thunderbolt.h                        |   14 +
 include/linux/usb.h                                |    2 +
 include/linux/usb/cdc.h                            |    2 +-
 include/linux/usb/composite.h                      |    2 +-
 include/linux/usb/gadget_configfs.h                |    2 +-
 include/linux/usb/ohci_pdriver.h                   |    8 +-
 include/linux/usb/serial.h                         |    6 +-
 include/linux/usb/tcpci.h                          |    6 +
 include/linux/usb/typec_tbt.h                      |    4 +-
 include/linux/usb/uvc.h                            |    3 +
 include/linux/usb/webusb.h                         |    5 +-
 include/linux/usb_usual.h                          |    2 +
 scripts/dtc/dt_to_config                           |    8 +-
 sound/usb/card.c                                   |    7 +
 tools/usb/ffs-test.c                               |   15 +-
 tools/usb/p9_fwd.py                                |    2 +-
 392 files changed, 15407 insertions(+), 5210 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/apple,sn201202x.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/hynetek,husb320.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/ite,it8851.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/jmicron,jms581.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/onnn,fusb15201.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/prolific,pl2775.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/realtek,rts5453h.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/renesas,rcar-gen5-dwc3.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/samsung,exynos8855-dwc3.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
 create mode 100644 drivers/thunderbolt/credits.c
 create mode 100644 drivers/usb/dwc3/dwc3-rockchip.c
 delete mode 100644 drivers/usb/gadget/legacy/tcm_usb_gadget.c
 delete mode 100644 drivers/usb/host/ehci-xilinx-of.c
 delete mode 100644 drivers/usb/misc/sisusbvga/sisusb_tables.h
 delete mode 100644 drivers/usb/phy/phy-mv-usb.h
 create mode 100644 drivers/usb/typec/cix_pd.c
 create mode 100644 drivers/usb/typec/fusb15201.c
 create mode 100644 drivers/usb/typec/husb320.c
 create mode 100644 drivers/usb/typec/ucsi/ucsi_itepd.c
 create mode 100644 include/linux/phy/rockchip-usbdp.h
