Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240879;
	b=bDRUvzUdGQrlnzgyFeNpEMcptOC5G8SFk3yOanF4wakuT5fKUO8+ubb6geZCjr/PDg/x
	 xKNecAedS7TBuMZIi85gGFc9i6JJK68GtDJK7KnH6c/pfUj2t/35zQDPj9uPjhSANn9Vq
	 rYYqJbxpvNzx6P3/7YJfIHLxz1u4nm13Nf3Gw0PNgRo2jqGV1Qj1Lwjj9wP07htinf8Nj
	 9BWO/aJqcj5EHT+roWUrXA86w8lmYMspXfkvJz8vyt/K/JQuqBgV9mON9CBqraYfnlbBI
	 RSh0+1LPfutuNLqrSMLZgMq9i5q7ymcNVoF1XNQU4jv4ufirdImzxE7p5A6FQQbLXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GMLZaGOp0ARkhoa21WG0vVTDA6TThHxHRAOeLR8KYp4=;
	b=sSzJBFdp4PSGS2dHyEkKySbzOkYeBevdSfcdMZ3egVvTiYUnc3b4GBdvkBpcyXsq2bBN
	 b/U50TqG0Yj7kQPRATZDEQfwy+fJUWkAWhlaRNtkl7qp3NQMPRhifZE/Bj01w/ozv/7iA
	 fzJj96BfA+wpwhzP45wxHUYZs9FicjbH0eppzZnWyeW3pjCCKBbauiZqlDpDTJTIKwlg8
	 BbWcxTqhzxApEWiXMx9u6VqZZkm1V54DVpKUXt0GylQuFroGT70LSaGq5YTKt+OkeTNNF
	 Rhuj3ZCHNse8zK/bEBIIYeCQL02+hxOtorTmk6Uq6UbgZR9rd8Wu5d4x+yhlBXT6mng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRNF0HPW;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC02C606A680;
	Mon, 14 Dec 2026 09:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC02C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRNF0HPW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797240878; x=1828776878;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GMLZaGOp0ARkhoa21WG0vVTDA6TThHxHRAOeLR8KYp4=;
  b=TRNF0HPW2bpamGDf6/JRVK1dEgxAxoPU7Kj9eRZcbNaHYRBlv1ye2+Lf
   FQ0VxlQtwzvir3pkEZOYXgN/VlyGs4qIgcix0+XDUvAYXiMPsDg8B+Szl
   tNgZRd4jWyp+Eh7/ZbwPAfyNLZXlHdDcAyITSS+4mNXz4qk7H2zniqIK5
   9bGIqVeaB3Vc9zxUu2f7I3XqBpKrOK6RwkrNnWn6bwa6addtQthXowg64
   1/y7Q/lTIkV6kXYg5knovlEcap5miLd14/1n9OXfN2kefp6IXlkdVKlv5
   c+dkQUJrsFwYQ9Uk9ikdHAQjmT7YZgmkklnGRcY9f1Uo2QNn3dfYzOUoZ
   w==;
X-CSE-ConnectionGUID: xLsxqAAmS2SpCkr0tOMjLQ==
X-CSE-MsgGUID: WCQs95vGTUCv4/dF1y+ztg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6145752"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6145752"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:34:38 -0800
X-CSE-ConnectionGUID: uq4rCxFSQbGG5GTm3y2fAA==
X-CSE-MsgGUID: GLobbcE0RXuipepdmR4MGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="8088518"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa010.jf.intel.com with ESMTP; 14 Dec 2026 01:34:35 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 8D7719B; Mon, 14 Dec 2026 10:34:34 +0100 (CET)
Date: Mon, 14 Dec 2026 10:34:34 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: yzddmr6@gmail.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jameson Thies <jthies@google.com>,
	Vladyslav Tymoshchuk <tvlad744@gmail.com>,
	Bertrand Jacquin <bertrand@jacquin.bzh>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable <stable@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] usb: typec: ucsi: Reset connector state in
 ucsi_unregister()
Message-ID: <ax-4KjaZes2eKyjf@black.igk.intel.com>
References: <20261205-upstream3-ucsi-unregister-reset-v1-1-201f7b2f4107@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-upstream3-ucsi-unregister-reset-v1-1-201f7b2f4107@gmail.com>

On Sat, Dec 05, 2026 at 06:55:06PM +0800, Zhendong Liu via B4 Relay wrote:
> From: Zhendong Liu <yzddmr6@gmail.com>
> 
> ucsi_unregister() frees the connector array but leaves ucsi->connector
> pointing at it and ucsi->ntfy as ucsi_init() set it. When it cancels a
> connector change work that has not run yet, it also leaves EVENT_PENDING
> set, as only the work acknowledges the change and clears it.
> 
> That state outlives the registration. Three drivers unregister and then
> register the same struct ucsi again: ucsi_glink when the remote
> processor restarts, ucsi_ccg after flashing new firmware, and
> ucsi_stm32g0 after a firmware update. The new registration then starts
> with:
> 
> - A dangling ucsi->connector. If ucsi_init() fails before it publishes
>   a new array, for example because the PPM does not come back from the
>   reset, the next ucsi_unregister() walks the freed array and frees it
>   again. ucsi_resume() and the power debugfs files also dereference it.
> - Connector change notifications that look enabled. A connector change
>   reported before ucsi_init() has registered the new connectors passes
>   the check in ucsi_connector_change() and indexes the freed array.
> - EVENT_PENDING possibly still set, so ucsi_connector_change() drops
>   every later connector change, including the one that ucsi_init() reads
>   from the CCI after it enables the notifications.
> 
> Clear ucsi->ntfy before tearing down the connectors, clear EVENT_PENDING
> when a connector work is cancelled before it ran, and set
> ucsi->connector to NULL once the array is freed, so that a new
> registration starts from the same state as the first one.
> 
> Notifications that race with ucsi_unregister() itself are not covered.
> As before, the glue driver has to stop delivering them before it
> unregisters.
> 
> This patch was prepared with the help of an AI coding assistant.
> 
> Fixes: e32fd989ac1c ("usb: typec: ucsi: ccg: Move to the new API")

That can not be the correct commit.

The line cancelling the work was originally introduced in commit
c1b0bc2dabfa ("usb: typec: Add support for UCSI interface").

> Cc: stable <stable@kernel.org>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-239672@kernel.org/
> Closes: https://lore.kernel.org/all/sashiko-outbox-248918@kernel.org/

I'm not completely sure what from these reports you intend to fix?
Both those commits are still pending. I think it's better we wait for
those - both of them are fixes after all.

Thanks,

> Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
> ---
> Found by reading the code, and reported by the Sashiko AI review on two
> other UCSI patches (the Closes: links). I have not reproduced the
> use-after-free and have no reproducer. Build-tested only:
> drivers/usb/typec/ucsi/ with W=1 (arm64, all UCSI glue drivers as
> modules) on the base commit below, no new warnings.
> 
> This neither depends on nor conflicts with Jameson's "usb: typec: ucsi:
> Enable notifications before registering connectors" v2 [1]. With that
> patch ucsi_connector_change() checks ucsi->connector, so the NULL store
> here is what keeps an early notification out, and clearing ucsi->ntfy
> becomes redundant but harmless.
> 
> After this patch, a read of the power debugfs files between a new
> ucsi_register() and the end of ucsi_init() finds a NULL ucsi->connector
> instead of the freed array. Bertrand's pending NULL check [2] covers
> that case.
> 
> I used an AI coding assistant for this work. It traced the leftover
> state through the glue drivers and drafted this patch and changelog. I
> have reviewed the change.
> 
> [1] https://lore.kernel.org/all/20261204012637.2469388-1-jthies@google.com/
> [2] https://lore.kernel.org/all/20261010120357.4937-1-bertrand@jacquin.bzh/
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index c605501aac5a..899708dccb62 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2436,16 +2436,22 @@ void ucsi_unregister(struct ucsi *ucsi)
>  	/* Disable notifications */
>  	ucsi->ops->async_control(ucsi, cmd);
>  
> +	/* Ignore connector changes until ucsi_init() runs again */
> +	ucsi->ntfy = 0;
> +
>  	if (!ucsi->connector)
>  		return;
>  
>  	for (i = 0; i < ucsi->cap.num_connectors; i++) {
> -		cancel_work_sync(&ucsi->connector[i].work);
> +		/* A cancelled connector change was never acknowledged */
> +		if (cancel_work_sync(&ucsi->connector[i].work))
> +			clear_bit(EVENT_PENDING, &ucsi->flags);
>  		ucsi_unregister_port(&ucsi->connector[i]);
>  		lockdep_unregister_key(&ucsi->connector[i].lock_key);
>  	}
>  
>  	kfree(ucsi->connector);
> +	ucsi->connector = NULL;
>  }
>  EXPORT_SYMBOL_GPL(ucsi_unregister);
>  
> 
> ---
> base-commit: 8e6abce7f32e9ef6b4300f461cdc004a8997d93e
> change-id: 20261205-upstream3-ucsi-unregister-reset-718f426b54f2
> 
> Best regards,
> --  
> Zhendong Liu <yzddmr6@gmail.com>
> 
> 

-- 
heikki
