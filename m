Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038434;
	b=Hpo5WUdG6TEfXBzqbAnaAugqsuNxwdsYlnJ9y3+Edyw0JzWlZcOiDcJ8rF/7on6J65MC
	 XnJS/Iq6rt11APLArVmMALYAF+O7/2ccbTJghvNNYsvUv5s4SCNBoCkQDUVy8x/YC7LOi
	 Q2jCCVjU//s863cGHNDs5+WKWrTttCgHmdaY7etV9mPF/aG1PnpZdwo90T1bpW9wJi6hn
	 TySqFVUUYae+7LjnwOBfFND7udyQLvqXuMmz2lUW05VlirF1kay9hyi2CltgnaoDckLho
	 TQQf+Ab3o+P2lFF7r7w+MfqRSPzPIPalZbD+4zEOOAsAINQA2cStI/LF8dlb/2sLeMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038434;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FtKk2YqgrbqrhRiDWni6ypH7bQbIT1Vo5spggg11PkE=;
	b=SUG7jCqIbcfs+c0lJNuy/hqvImHxWlPBApT5iWn8eX4wEWjTpvchpsKrDb5TUCm01gVq
	 v8jQqhpqtQMlQkLSS02qcobYB/tmYNYIidRZCZi8Aom0x286OdWrEBIqHRRBEgMf7dyCn
	 CtKZ7AEuUJfqAMwlaY9Yj8XKbNYwf48Ns2/0AwzwFEGmpni6Yp1WJqwy+j9uGbF9OqU4c
	 Bf+TjEVAwSvOZysQJsYNFJxPpxZFc9X22UtxaQpCrrbpse/nTlMnZ1u8lv0StFlRbsA2J
	 QJ5UbyoFyW7FBxkdVd+CUsA2FzScRAOISQAvPBSBDhucoYy9714nyXz6Ds+WQLmZu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVghAhYY;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C22A606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C22A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVghAhYY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798038434; x=1829574434;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FtKk2YqgrbqrhRiDWni6ypH7bQbIT1Vo5spggg11PkE=;
  b=LVghAhYYuwiFRSAPX6T+X1g4sPsi0fBnA/VF19Bkn2fj6nGGKXl9ZCzm
   xNzSIrJfvGU0rAabvTMYnhpkurYBcAze9cnC/5dATd8DlzZO4142Gid22
   ES+juYlHe8W/bUZpP5cDz1qdZgbRVtv0nBOduljlTZF6xwzzREf+hgKT2
   SuNXduNC7oNyN2YL5+VlYk9BTseNeeYDhPIjAMgbcgm9ex4Arvj+wp8ha
   59ZfSThP2T0hRqN8lSz0eGwSNHqOkFEeG+aDuSIL8FOTwqALmUF6f2JzV
   LwHtQoH4BIjdUTqUuhegvYet0+UHs0RV72Oj/5YaUFpHZRhYhlYEmQt7y
   w==;
X-CSE-ConnectionGUID: snqgqIuCSbCzh5QR/zuEpQ==
X-CSE-MsgGUID: He/+bX4vQAKMe1DZAatQDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7094072"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7094072"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:07:13 -0800
X-CSE-ConnectionGUID: WAipYoXOSEWUqfThlTX4sA==
X-CSE-MsgGUID: /oDogyEaTjax8ugW6JHMbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19258168"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 07:07:11 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id C934399; Wed, 23 Dec 2026 16:07:09 +0100 (CET)
Date: Wed, 23 Dec 2026 16:07:09 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: "Hu, Yuran (CW)" <yuran.hu@hp.com>
Cc: "westeri@kernel.org" <westeri@kernel.org>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"chunfeng.yun@mediatek.com" <chunfeng.yun@mediatek.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"Gagniuc, Alexandru" <alexandru.gagniuc@hp.com>,
	"Yu, Zhiwei (Thin Client Linux)" <zhiwei.yu@hp.com>
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Message-ID: <20261223150709.GM167635@black.igk.intel.com>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261218130623.GA13546@qnap.lan>
 <MW4PR84MB1369EF0EA3CEE406AF8BB3A5EF592@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261221131824.GA11385@qnap.lan>
 <MW4PR84MB1369C866E77FF3D6073D9F6DEF27A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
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
In-Reply-To: <MW4PR84MB1369C866E77FF3D6073D9F6DEF27A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>

Hi,

On Wed, Dec 23, 2026 at 06:17:33AM +0000, Hu, Yuran (CW) wrote:
> Hi,
> 
> > Do you have chance to try Intel host as well?
> 
> Yes. I repeated the test on an HP Elite t660 (Intel Gen12 host) with the
> same HP Thunderbolt 4 100W G6 dock (NVM 45.83), using the stock Ubuntu
> 7.0.0-56-generic kernel with thunderbolt dynamic debug enabled by
> reloading the module. On one boot I ran 11 suspend/resume cycles: 8 s2idle
> and 3 S3. Four of the s2idle cycles and one S3 cycle were the first resume
> after re-enumerating the dock. In all 11, the link was up on the first
> poll: no "link is not up" samples, no "lost during suspend", and no USB
> disconnects during suspend.
> 
> This is not a like-for-like comparison. The link runs at 10 Gb/s x2, and
> the only retimer enumerated is on the host side (vendor 0x8087, device
> 0xd9c); the 0x1da0 retimers are not enumerated.

Hm, the link should train at Gen3 (20Gx2) on Intel too. If not that
typically is related to the cabling (but could be also related to retimer
firmware) on either side of the link.

> > This one here (usb 8-1) looks to me that it's the USB 2.x that goes over
> > the same wire, can you check?
> 
> I checked. usb 8-1 is the USB3 side: when the dock is re-enumerated the
> log shows "usb 8-1: new SuperSpeed Plus Gen 2x1 USB device", so that is
> the tunnel over USB4. The USB 2.x devices are on bus 7 ("usb 7-1: new
> high-speed USB device").
> 
> In the failing resume none of the bus 7 devices disconnect. They only get
> four "reset high-speed USB device" messages at 342.8-344.2 s, while the
> four bus 8 devices disconnect at 344.49 s. The other failing cycles show
> the same pattern. So the USB 2.x devices stayed enumerated while the USB4
> link was reported UNPLUGGED/CONNECTING. I cannot tell from the log
> whether the USB 2.x link dropped briefly during suspend, only that those
> devices were not re-enumerated.

OK

> > I would like to see the whole dmesg (remove all the identification like
> > UUIDs if you don't want to share them). Full dmesg is important to see
> > the whole picture and also what people have in their command lines.
> 
> Here are the full sanitized logs (MAC addresses, UUIDs, serial numbers
> and hostname removed), both starting from boot:
> 
>   AMD (HP EliteBook 6 G2a, Ubuntu 7.0.0-48-generic):  https://sharenotes.dev/safe-fly
>   Intel (HP Elite t660, Ubuntu 7.0.0-56-generic):  https://sharenotes.dev/blue-pigeon
> 
> Dynamic debug was enabled by reloading the module with "modprobe
> thunderbolt dyndbg=+p" and re-enumerating the dock, not on the kernel
> command line. Because dynamic debug filled the kernel ring buffer, I
> exported the logs from the journal using the original kernel timestamps.

Thanks, from the logs I can see that the link stays in training until the
CM disconnects it. Then few seconds after we get plug event again and the
link is fine.

BTW, you can also enable dynamic debug via sysfs, see:

https://github.com/intel/tbtools#debug-logs

> The AMD log covers two failing s2idle cycles, the D3cold unplug/replug
> and a third failing cycle. The Intel log covers the 11 passing cycles.
> All runs are on unpatched kernels. The AMD kernel command line is:
> 
>   BOOT_IMAGE=/boot/vmlinuz-7.0.0-48-generic root=<redacted> ro quiet
>   splash crashkernel=2G-4G:320M,4G-32G:512M,32G-64G:1024M,64G-128G:2048M,128G-:4096M
> 
> The Intel one is the same apart from the kernel version. Neither has a
> pcie_aspm option. The AMD log also has an amdgpu WARNING at 273.2 s during
> the module reload that I have not investigated.

Okay thanks for checking it.

> > I would rather figure out what is going on and hopefully fix it then in
> > the correct place, not add workarounds that may hit us back later on.
> 
> Agreed, I would rather understand it as well. Two more data points that
> may help:
> 
> - With a locally modified module on two of the AMD hosts, skipping the
>   retimer scan done at enumeration made the first resume after
>   enumeration take about 0.2 s with no disconnect. With the scan enabled,
>   the ~4 s resume and the disconnect came back. I have not narrowed down
>   which part of the scan matters.
> - An HP Thunderbolt Dock G2 (TB3, no retimer) on an AMD host did not show
>   the problem in 7 resumes.

These are good points. There is one issue with the retimer scan code that
it skips unsetting inbound SBTX on first error and that may affect. I
wonder if you can test the below patch with tracing enabled? So pull the
latest tbtools from:

  https://github.com/intel/tbtools

It needs to be the latest since I just pushed today some improvements.

Then once you have applied the patch and booted do this:

1. Enable driver dynamic debugging (see above).
2. Tracing

  # tbtrace enable

3. Plug in the dock wait that it's enumerated
4. Do single s2idle cycle with the dock connected
5. Disable tracing

  # tbtrace disable

6. Take html dump:

  # tbtrace dump -vv -H > trace.html

And then send to me. That trace also includes kernel dmesg so no need to
send that separately.

------------------

diff --git a/drivers/thunderbolt/retimer.c b/drivers/thunderbolt/retimer.c
index 9be0fd7fbe01..ab35e7c1c40e 100644
--- a/drivers/thunderbolt/retimer.c
+++ b/drivers/thunderbolt/retimer.c
@@ -240,10 +240,8 @@ static void tb_retimer_unset_inbound_sbtx(struct tb_port *port)
 
 	tb_port_dbg(port, "disabling sideband transactions\n");
 
-	for (i = TB_MAX_RETIMER_INDEX; i >= 1; i--) {
-		if (usb4_port_retimer_unset_inbound_sbtx(port, i))
-			break;
-	}
+	for (i = TB_MAX_RETIMER_INDEX; i >= 1; i--)
+		usb4_port_retimer_unset_inbound_sbtx(port, i);
 }
 
 static ssize_t nvm_authenticate_store(struct device *dev,

