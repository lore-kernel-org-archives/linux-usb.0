Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244990;
	b=Kqv8eVEszHIKreI8tMKDArXK0G8kXLFCAdmtgCt0SYVSoEqBy8W5td2/0PDT6ruymJuB
	 b482Z51QNXOyagxwTnZWbveLBMEkXG5rqTZinpBpMNdGLxN9WRo70e6PJqGA4CcWGVYUk
	 +C6ipxVNsvsvKPBPLlXEONwiYHN7h8xtrcoCJ+BcdRB1Q98UXrnMNLgUhSOyIBUQ0Z1VZ
	 ErOv1UlmUO1hyR4LD+9741g+nhXamzlMN4E5Y7NKE4c+kq8a96OJAmB30/C5poNlOw5NE
	 icrnVwoc5ohEyeN1KI3XbipZiohTsBr9w8m+hvV48X7WUkYdA9pBlUnbGykIEYSjMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244990;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ijAk9vlEBCbM8ZEz4pbpw+9OxoYaC8VxQ6R4ifAF/b0=;
	b=sPkCS6O9E7t+tbR0nE3xFKiPMn2QS20vhmMAo1m4gzknrmq268G3Udq67IdlZFkpXWRd
	 +lOWb9thQ0gk+hlDNaCxb0ebKQd7QXmcCgGnXHjxgGHnvLa5CFBsVHoU7JHWCyGy/XrM7
	 cVFYrSFGj/9jUPptcgMqct6+q+HArFiytdFMagOS9cG+f7BJtqidRag/b/y5JfI0fNu0B
	 RnGqJquESXsjkHRZYz3kDjK2UQbbM4F+M7NZS6MMvCtGf3rr8LziEdmg/mHC9yH+kSzJA
	 OdMyDNKDvsp6YGUkDguwwdbN2MmVN7BKEeH0irw3mBPnKHCGJXeLzko1io6niGzi2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1fKXu0J;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0AE606A33B;
	Mon, 14 Dec 2026 10:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0AE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1fKXu0J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797244990; x=1828780990;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ijAk9vlEBCbM8ZEz4pbpw+9OxoYaC8VxQ6R4ifAF/b0=;
  b=i1fKXu0Jo/SYVDFVLgYx21y/ZLKvfL2A1S3PPbqIkRRT1px4w1gnOlbZ
   3TYRmx5YD6koJ0dvNlVcgiPuukpflvCbLrJWDwTUsc6RXPT02glB142Vt
   nT1e/3oZjgocYqsZLtb0xshjDd1T2ur56b9hn8ceaChmiX+d3NFGlsSc4
   jcExwmqmZ3OI9FDmFpnIU1DEyJnIwnDLh5VFIJ/GGqOJfqcD3anLt/Y6H
   EYWjosjeUhZHPYom7JFO7czxI1CT8ly7qEos2wv6eYz2b0rW8wXKAn3hh
   2+Fkw4enJaB8j1i314kd4mkitdoELnSWB2fjoN5Gf0hrS8bXkWEmXpDbV
   A==;
X-CSE-ConnectionGUID: 2ei9HRsdQDWWSmb4LrX0mQ==
X-CSE-MsgGUID: qnxKNNXLRRurWcTwVw8NEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6256412"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6256412"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:43:06 -0800
X-CSE-ConnectionGUID: skpitJdRTNObw3gV02g37g==
X-CSE-MsgGUID: /bkNqmG/RW+kwY+Br1iWFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18247243"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa012.fm.intel.com with ESMTP; 14 Dec 2026 02:43:05 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id A4F9E9B; Mon, 14 Dec 2026 11:43:03 +0100 (CET)
Date: Mon, 14 Dec 2026 11:43:03 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Matti Paksula <matti.paksula@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: clamp returned message length to
 buffer size
Message-ID: <ax_IN3a8rwffYnWP@black.igk.intel.com>
References: <20261206100349.15-1-matti.paksula@gmail.com>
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
In-Reply-To: <20261206100349.15-1-matti.paksula@gmail.com>

Hi,

I'm sorry to keep you waiting.

On Sun, Dec 06, 2026 at 10:03:49AM +0000, Matti Paksula wrote:
> ucsi_sync_control_common() only copies at most `size` bytes from
> MESSAGE_IN into `data`, yet ucsi_run_command() returned
> UCSI_CCI_LENGTH(*cci) unclamped.
> 
> If a PPM reports a CCI length larger than the caller's buffer `size`,
> callers that derive element counts from the return value can read past
> the end of their buffers. On a Lenovo ThinkPad X1 Carbon Gen 14 (UCSI
> 2.x/3.x PPM), the first UCSI_GET_PDOS call in ucsi_get_pdos() requests
> UCSI_MAX_PDOS (4) PDOs into a 16-byte slice of con->src_pdos[7], yet
> firmware reports UCSI_CCI_LENGTH(*cci) == 24 (6 PDOs). Because the
> unclamped return value gives num_pdos = 6 (which is >= UCSI_MAX_PDOS),
> the second call fetches the remaining 2 PDOs and ucsi_get_pdos()
> returns 8, setting con->num_pdos = 8 and triggering out-of-bounds reads
> in ucsi_psy_get_voltage_max() and ucsi_psy_get_current_max():
> 
>   UBSAN: array-index-out-of-bounds in drivers/usb/typec/ucsi/psy.c:122:23
>   index 7 is out of range for type 'u32 [7]'
>   Hardware name: LENOVO 21V7CTO1WW/21V7CTO1WW, BIOS N4OET56W (1.19 ) 11/11/2026
>   Call Trace:
>    ucsi_psy_get_prop+0x4d4/0x510 [typec_ucsi]
>    power_supply_format_property+0x102/0x3c0
> 
>   UBSAN: array-index-out-of-bounds in drivers/usb/typec/ucsi/psy.c:188:23
>   index 7 is out of range for type 'u32 [7]'
> 
> The same unclamped return value also affects ucsi_register_altmodes(),
> which iterates up to `len / sizeof(alt[0])` over `alt[2]`.
> 
> Clamp the length returned by ucsi_run_command() to `size` whenever a
> destination buffer `data` was supplied, so callers never observe more
> bytes than were actually copied into `data`. Also guard `index <=
> con->num_pdos` in ucsi_psy_get_voltage_now() so an RDO object position
> beyond the stored PDOs (both during port registration before
> ucsi_get_src_pdos() has populated con->src_pdos, and for EPR object
> positions > 7) cannot index past valid entries in `con->src_pdos`.

That explanation is a bit odd, but I think I got the message. You
want to make sure that ucsi_run_command() return size is limited to
the buffer size, right?

Since this is a workaround for a FW issue, there should be a check and
a print in the code. If the size is less than the actual buffer length
then print a warning, or at least use dev_dbg..

I must ask that you improve the commit message. If you use LLMs, then
just ask them to summarize that explanation. Tell them to avoid words
like "clamp", and don't allow them to list anything. The subject line
seems to be tricky for even the latest LLMs. Make sure the subject has
the function that is being modified, and it should become fairly
clear even when generated.

Or, just use your own words. :)

Thanks,

> Fixes: 1f4642b72be7 ("usb: typec: ucsi: Retrieve all the PDOs instead of just the first 4")
> Fixes: 992a60ed0d5e ("usb: typec: ucsi: register with power_supply class")
> Cc: stable@vger.kernel.org
> Signed-off-by: Matti Paksula <matti.paksula@gmail.com>
> ---
>  drivers/usb/typec/ucsi/psy.c  | 2 +-
>  drivers/usb/typec/ucsi/ucsi.c | 8 +++++++-
>  2 files changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/psy.c b/drivers/usb/typec/ucsi/psy.c
> index c8ebab8ba..bd4c33cf9 100644
> --- a/drivers/usb/typec/ucsi/psy.c
> +++ b/drivers/usb/typec/ucsi/psy.c
> @@ -149,7 +149,7 @@ static int ucsi_psy_get_voltage_now(struct ucsi_connector *con,
>  	switch (UCSI_CONSTAT(con, PWR_OPMODE)) {
>  	case UCSI_CONSTAT_PWR_OPMODE_PD:
>  		index = rdo_index(con->rdo);
> -		if (index > 0) {
> +		if (index > 0 && index <= con->num_pdos) {
>  			pdo = con->src_pdos[index - 1];
>  			val->intval = pdo_fixed_voltage(pdo) * 1000;
>  		} else {
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9e453d216..04af3d786 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -163,7 +163,13 @@ static int ucsi_run_command(struct ucsi *ucsi, u64 command, u32 *cci,
>  	if (ret)
>  		return ret;
>  
> -	return err ?: UCSI_CCI_LENGTH(*cci);
> +	if (err)
> +		return err;
> +
> +	if (data)
> +		return min_t(size_t, UCSI_CCI_LENGTH(*cci), size);
> +
> +	return UCSI_CCI_LENGTH(*cci);
>  }
>  
>  static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
> -- 
> 2.56.1
> 

-- 
heikki
