Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322995;
	b=ydxZgpdUD4R9SYHGdscDfR8scQKChepiGeHJCaQtp2HLwpZF3arjB5U/tGP2BKKasGZU
	 WE8j6YYtOZJ3HYgkFl70EoRGVA9Njwd4rH9lJi0bdt+yHMyeW+PArmV91EtHT8XKsRw61
	 9axVsfiKOeWdnik1+P6mOrywEJdjbWawY7Vx4r75Dy42Th3E8X9ejLvfKRrXXWfqi8qza
	 lcFL687hyz20bYdWnGDI0uuR0jOiB1trrDtWnz3GsBZZqcYNwH1mbhweaCbnihIwpOSd9
	 4mmpI/NLB0NSVPmjXb9CN5yV+hbCbk5kqVMUKHcP8puFosjlgvBfwMTMAjFCYt/UwQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322995;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Ds766aiDx7uLB68ROgfkGekS47Toir3O+3EuaX+HxXE=;
	b=QMDai75sJZDzZSCFsAfSQKrxNSnnGZJnPecrIu+ZQm+0MCrqQXXYpXdWSA+tc/YjbaHe
	 rpuuDYT88psrc4lAH8Mw+8zr/pXgf0piwCkv+D8tmaYFIvyTl23Vcm+vUfwDu2BP+1WoP
	 +gacHTLrWfBl7ZFwpcFAKiQZfZ1I6tIcpi/2vFxG7uh4axwFoIAaH8zTwBcj2bDrLPkGB
	 ztpIH8ahcYOSG3u1BV4uhU7+OwL5D5+A2X5kFdyi3QnelyWAxClVSfxzBVuZZI3GHdFXo
	 +Ih0d/Aan7V5Dxyf6P3HuUqIEb9GSBBRjen7mPda5+lGqA4T1egiyyQalzJZNqCBNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kA4sL5Dn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D9E606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 08:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kA4sL5Dn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8F71F00936;
	Tue, 15 Dec 2026 08:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322994;
	bh=Ds766aiDx7uLB68ROgfkGekS47Toir3O+3EuaX+HxXE=;
	h=Date:From:To:Cc:Subject;
	b=kA4sL5DnJL4IlcCeVMDOlxszSzpeABBd+OEvV6xglCClMfwZUlUq4srDXfXhwpH57
	 pzkLJ1xSYqekVIVXWJ2cwVbTipNgEjKxd0C/9iz1FzzHLYQGkdXc9SMHAJqL1LepZ7
	 H6hF8w1Jey4gn7mGG3yvRdtp4c+joNeDsEzGwWqRg8NMEZFVFCuusU03e97qSElVxy
	 JWy+1ACFdqlUWd+AfrmPsKr9IDr+tZsH9dxTCvc/QuHjHUwkoyGxYaSkZU+uLTK4nn
	 SwnqxEgT2yWO7JXtJ48H23/q0ddILlHgmYMFBlLR9KFr5e/HQX9Qx+jkSVnaGosUZr
	 Y/HlsucywwySQ==
Date: Tue, 15 Dec 2026 10:23:09 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>, Lukas Wunner <lukas@wunner.de>,
	Andreas Noever <andreas.noever@gmail.com>,
	linux-usb@vger.kernel.org, Mika Westerberg <westeri@kernel.org>
Subject: [GIT PULL] USB4/Thunderbolt changes for v7.5 merge window
Message-ID: <20261215082309.GA537374@thinkpad>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hi Greg,

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt.git tags/thunderbolt-for-v7.5-rc1

for you to fetch changes up to e0bc59811c86cfeacf85c25f794c5893504d4658:

  thunderbolt: Drop WARN_ON() in tb_disconnect_pci() (2026-12-10 15:36:22 +0200)

----------------------------------------------------------------
thunderbolt: Changes for v7.5 merge window

This includes following USB4/Thunderbolt changes for the v7.5 merge
window:

  - Rework tunnel credit allocation.
  - Add support for shared flow control.
  - Use restricted shared flow control for DMA tunnels.
  - Introduce USB4STREAM coupling.
  - Improve USB4 router UUID generation.
  - Various smaller fixes, improvements and cleanups.

All these have been in linux-next with no reported issues.

----------------------------------------------------------------
Chunfeng Yun (4):
      thunderbolt: Fix error handling and unwind paths in nhi_probe()
      thunderbolt: Increase the lane adapter link-up timeout value
      thunderbolt: Decouple the waiting time of TB_PORT_UNPLUGGED and TB_PORT_UP
      thunderbolt: Drop WARN_ON() in tb_disconnect_pci()

Gil Fine (2):
      thunderbolt: Add support for shared flow control
      thunderbolt: Use restricted shared flow control for DMA tunnels on intra-domain links

Konrad Dybcio (1):
      thunderbolt: nhi: Clear ring interrupts when not using MSI-X

Mario Limonciello (1):
      thunderbolt: Always generate the USB4 host router UUID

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

Sven Peter (1):
      thunderbolt: Drop the DP tunnel activation callback data

 .../ABI/testing/configfs-thunderbolt_stream        |   98 +-
 Documentation/ABI/testing/sysfs-bus-thunderbolt    |   63 +-
 Documentation/admin-guide/thunderbolt.rst          |  119 ++
 drivers/thunderbolt/Makefile                       |    2 +-
 drivers/thunderbolt/credits.c                      |  685 +++++++++
 drivers/thunderbolt/ctl.c                          |    4 +-
 drivers/thunderbolt/debugfs.c                      |   45 +-
 drivers/thunderbolt/domain.c                       |  109 +-
 drivers/thunderbolt/icm.c                          |   49 +-
 drivers/thunderbolt/nhi.c                          |   62 +-
 drivers/thunderbolt/path.c                         |  101 +-
 drivers/thunderbolt/stream.c                       |  971 +++++++++++-
 drivers/thunderbolt/switch.c                       |  427 ++++--
 drivers/thunderbolt/tb.c                           |  345 +++--
 drivers/thunderbolt/tb.h                           |  229 ++-
 drivers/thunderbolt/tb_regs.h                      |    4 +-
 drivers/thunderbolt/test.c                         | 1620 ++++++++++++++++++--
 drivers/thunderbolt/tunnel.c                       |  671 +++-----
 drivers/thunderbolt/tunnel.h                       |   31 +-
 drivers/thunderbolt/usb4.c                         |   28 +-
 drivers/thunderbolt/xdomain.c                      |  163 +-
 include/linux/thunderbolt.h                        |   14 +
 22 files changed, 4778 insertions(+), 1062 deletions(-)
 create mode 100644 drivers/thunderbolt/credits.c
