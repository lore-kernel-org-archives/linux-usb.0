Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797318;
	b=I8a1yhiud7058X4plSN0T735Jr0WG49R3bkBNwugkxWbh1e/0ceGCtQgIjy95W0Rb362
	 tseDwU1tOKGnQDuKskgmVbs0zX/3Qtgw3D/Lb3yTPqSXu4K0KOuPr2Y18v9j0puwpjYnn
	 hk6kEVZtVs6F26W8Ly9YCtlS+Wl8r0hgQROBJEd2LjyCfMYBbMELIdg1HGVcWNtf7lzj+
	 viFgpPPll1Bx7qWAvnAbEitstsC0u+DCXZqckmxMvsy1O5mfKa6VhnbQO79a+hmvw0BjP
	 p4mNyAhB3w4hCLwY95HX6MZRCDNl4/z6OVzUP/mZoDV4rg0kKKzNJ2KRas8HHgcdv6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oXH1eVS4rYTZmJ7BmVLMCezNjQeN8AeXrHmCun0Fjfo=;
	b=mlMCNBZlvqA/fbybYVyAAOBXJJh5Yht3YgkzJcL1kRWc2sirsfyX1+YUSMAINrmRjhyZ
	 hZy8GSxQ0D1UpWD0p4Q9B0OqR2VsRbu9Z+P4FbTXWI5hbugGYM39Nlf59ITQRBvUhp9I9
	 7kEOcmbEjcLesOBK09XAo8QFd44RYxAQWBQHWkULI2bH2IHUonY5VFmn5mPJPPdloZqkL
	 Kqd6ODVZpuoANGz357G/RgK68aKhlpQziQcoBAy8hrzACZN8OtxXD1b9kgAQuLIaI92zf
	 IhAj0B0es125CWGFBXGba+F7YXtEvs36LycmmJZkuRK/1919YWpRmlguWFZMARPIjRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3RpJIln;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9AA606A31D;
	Wed,  9 Dec 2026 06:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3RpJIln
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796797318; x=1828333318;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=oXH1eVS4rYTZmJ7BmVLMCezNjQeN8AeXrHmCun0Fjfo=;
  b=e3RpJIlnyzzuuKC7Uih7lSPHTy8ajXKacEvKxIzo2bJNLiFh8zZ0EfhF
   9QfL4eL0FiOM2Ek5P/XV0dDfF9XQnZIZyK7snAd94OXZQKX2LXV1EcJRY
   2TZH3gPt4xylXzDTG3Eri2fwiLFtSCpGsldX8JOEv8Z+EcvBbZfpWdffM
   nqn6bus+hLMu89pduFk9b0sU/DGm9++yOkrrSEAzXlYuUCZgDY1sF/Q1f
   icJDe/GGGH+MGZdQycHXT7Uy7WlQgCmURcy6op38vJq9Ldh0vlC/EgQR9
   XFIFBdNxn3HAG9GNNi4eK74dH82KrFc+FTO7XbTrTQgcF1RJV9qm7oImY
   w==;
X-CSE-ConnectionGUID: 3enkhGfVT4u/tKASDcuUmQ==
X-CSE-MsgGUID: t+qnMqSISMuF2Ri2vKE5FA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5611020"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5611020"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:21:57 -0800
X-CSE-ConnectionGUID: aVlw1Ym5TgWxTCO+moiblA==
X-CSE-MsgGUID: I3DLhxXAQ1mBNLNrgjCjiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285003"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa003.fm.intel.com with ESMTP; 08 Dec 2026 22:21:55 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id F0BD599; Wed, 09 Dec 2026 07:21:53 +0100 (CET)
Date: Wed, 9 Dec 2026 07:21:53 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sven Peter <sven@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
Message-ID: <20261209062153.GE210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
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
In-Reply-To: <20261205083342.4009278-15-chunfeng.yun@mediatek.com>

On Sat, Dec 05, 2026 at 04:33:39PM +0800, Chunfeng Yun wrote:
> tb_disconnect_pci() uses WARN_ON() if the upstream PCIe adapter port
> or the associated PCIe tunnel cannot be found. This triggers a full
> kernel stack trace in dmesg.
> 
> However, tb_disconnect_pci() is invoked when userspace deauthorizes
> a router via sysfs (writing 0 to 'authorized'). Under dynamic runtime
> conditions, an upstream port or active tunnel may not exist.
> For example:
> - If a USB4 router fails to resume or is unplugged during system/link
>   sleep, the disconnect flow may tear down and free the PCIe tunnel
>   before userspace deauthorization runs.
> - If PCIe tunnel activation previously failed (e.g., due to link
>   training or Type-C handshake hiccups), the tunnel was never
>   established in the first place.
> 
> it seems unnecessary due to it does not indicate a kernel bug.
> Furthermore, it causes unnecessary kernel panics on systems
> booted with panic_on_warn.
> 
> Since -ENODEV is already returned to notify callers, simply drop the
> WARN_ON() checks while keeping the -ENODEV return.
> 
> Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
> 

I saw this in some other patch but Fixes: should not be separated with an
empty line. So:

Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---
> v4: Add Fixes in commit message
> 
> v3:
> * Modify commit message.
> * Reworked sw->is_unplugged checks to directly drop the WARN_ON(!up)
>   and WARN_ON(!tunnel) checks in tb_disconnect_pci()
> 
> v2: no changes
> ---
>  drivers/thunderbolt/tb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 57c11ba13459..5f674c305d43 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
> @@ -2267,11 +2267,11 @@ static int tb_disconnect_pci(struct tb *tb, struct tb_switch *sw)
>  	struct tb_port *up;
>  
>  	up = tb_switch_find_port(sw, TB_TYPE_PCIE_UP);
> -	if (WARN_ON(!up))
> +	if (!up)
>  		return -ENODEV;
>  
>  	tunnel = tb_find_tunnel(tb, TB_TUNNEL_PCI, NULL, up);
> -	if (WARN_ON(!tunnel))
> +	if (!tunnel)
>  		return -ENODEV;
>  
>  	tb_switch_xhci_disconnect(sw);
> -- 
> 2.45.2
