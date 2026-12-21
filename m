Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865038;
	b=NN7YT1cg822h9I2tFj8FQVQh84u7c5OR3tGmlkScEyr8AZ5wswo8+srwBSEO4NMB5+IG
	 hygdgUYI5eRzh8rFcrhc5iD79ibnNF8R77WEugbmunAiNFaxeVwaF+j+Q2X4632XiHey4
	 S/IQ74mB2c9UgMXzW+EezufUmW6dz/NAy4Kc/VjA1c5MtEJCVnyzuGFcIhopUuo2HIUnf
	 fasKQ2ANOL9NE8NZLn/4BUhRDBhX6TgMJyttvHzbi8BPEjX0HtOCxdTEPcvnM+YatnjK5
	 fLV2+jCVztxRmRlUbx9aXlQdgjEmkQCrrXMXYZlJW4lIiQVKVaZUxHL6A17M2QMNaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865038;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=I1X4wz9CbrwSa/MghQ+Mj0bLSXuG/ldBpY6sh8bJnEc=;
	b=MTmMLHKn1M+99JAWB2GIQMiF+KRhZXln9RDFauxf40r2sAZ6pdxR9TBG/hVt8ZuruwyE
	 6CTA/BHYsfUxo9c2tV97FxNj5NFOtj9gMaglBKzi3xrSGN1xRHHi8Pn7/G6AP+5AM4YQJ
	 s6av1+jnQuGJTnNuJoko+xJL5pahNAvxqtqpo11SOhEiO01DwvYsCizXrMtdgdBwNUVaj
	 76jSaD2Uqs+NDbM/i8I56Zfmuuzl14csb/+HAaGVopcxGqp0A4e1MVXHv7EC35MTFrYMh
	 XRX2KqDWaiCI7qCcln7KvFpcD8T1Ucl0NsjC3QRhp+2fdn9NYYoaRqAF4mekThhesHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="T/SgX3HZ";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5653E606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 14:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5653E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T/SgX3HZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797865038; x=1829401038;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=I1X4wz9CbrwSa/MghQ+Mj0bLSXuG/ldBpY6sh8bJnEc=;
  b=T/SgX3HZU5WsVzNDSpaAzatCBMiKMc1nDY85MHXkVHYLgOtnMlfx2FWO
   4xXhCNaa6t32DUCGz2OO+P82eKLZwwMMosFL9qszSZn216j37zcLUb4Bi
   eN8GPrJ/gv5qizLiSS8/NcYA5kLN9v+gx9SCOF2rGTXskQ8OoERzBi0yG
   gG8euk8FT8irTRLJxIWs6b3x/RC1C8DJZoit7yXVYqlHVFTgFaGOywDEY
   9FWB67xn6dBRCjZiU4Y4V1xq7j/N41UTFAdbXGxjJfX5HNmE3WvpoGb1v
   L7El82tcfI/PZ9+sWyvHAZ1K3dHWduaJ+4psF7uQIHCbheW1X7l0TVFnb
   Q==;
X-CSE-ConnectionGUID: wOGGAQjrRSObpDiMu8Bw8w==
X-CSE-MsgGUID: ZUT+7QSVR3uGLC+40YztKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6980132"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6980132"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:57:17 -0800
X-CSE-ConnectionGUID: dJuimYclRK6oER9qV8LY1w==
X-CSE-MsgGUID: H+rU4ZMrSOqEc0zd6L7QWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18846229"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 21 Dec 2026 06:57:16 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 5423299; Mon, 21 Dec 2026 15:57:15 +0100 (CET)
Date: Mon, 21 Dec 2026 15:57:15 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: David Melikidze <mezigore@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Peter Walker <peter.walker78@gmail.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi_acpi: Correct the connector count on
 Acer Predator Atlas 8
Message-ID: <ayk-S4mnvvJYXpRl@black.igk.intel.com>
References: <20261216184651.81383-1-mezigore@gmail.com>
 <20261219174009.240284-1-mezigore@gmail.com>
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
In-Reply-To: <20261219174009.240284-1-mezigore@gmail.com>

Hi,

Thanks for the patch.

On Sat, Dec 19, 2026 at 05:40:09PM +0000, David Melikidze wrote:
> The Acer Predator Atlas 8 (PA08-I51, BIOS V1.05) has two USB Type-C
> ports, ACPI devices CR01 and CR02 under the UCSI device, but its PPM
> reports bNumConnectors 1 in GET_CAPABILITY. It answers GET_CONNECTOR_
> CAPABILITY and GET_CONNECTOR_STATUS for connector 2 like for a real
> port (the same capability value, 0x03e7, as for connector 1), and
> raises Connector Change events for it.
> 
> With one connector registered, the events for connector 2 are rejected
> by ucsi_notify_common() since commit d2d8c17ac01a ("usb: typec: ucsi:
> validate connector number in ucsi_notify_common()"), and nothing reads
> or acknowledges them. The PPM repeats them from 10 s after boot, with
> nothing plugged in: "bogus connector number in CCI: 2" was logged 2119
> times in 10 minutes (212 per minute, 12,700 per hour). While it does,
> nothing registers a charger plugged into connector 2's port, and port0,
> the only port, does not follow a charger in the other port either.
> 
> Correct the connector count to 2 on this model, as the Dell XPS quirk
> does for the alternate mode details: after a successful GET_CAPABILITY
> that reports exactly one connector. The core then registers both ports
> and handles their events through its normal path.
> 
> Tested on the Predator Atlas 8 with kernel 7.3.9-ogc2.1, building
> typec_ucsi and ucsi_acpi from this tree for it. With the stock modules
> the log had 2119 "bogus connector number in CCI: 2" lines in 10
> minutes; with these, none in 17 minutes awake. The only ucsi lines
> after the initial registration were two about connector 1's partner
> when a charger was moved to its socket. A 45 W USB Power Delivery
> charger in connector 2's socket was registered by port1 as a PD
> partner (5, 9, 15 and 20 V) and ucsi-source-psy-USBC000:002 was online
> at 20 V, 2.25 A. Six unload and reload cycles registered both ports
> each time, and port1 and its partner were unchanged after an 18 minute
> s2idle cycle with the modules loaded.
> 
> This patch was prepared with an LLM coding assistant (opencode with
> Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
> the device.

LLMs sure are chatty. All you need to say here is:

The PPM on this board reports only one connector in the response to
the GET_CAPABILITY command even though it actually has two connectors.

Fix the number of connectors in a DMI quirk. That makes sure both
connectors are registered correctly, and removes "bogus connector
number..." error message flood.

Thanks,

> Link: https://lore.kernel.org/linux-usb/CAPv=dGA4maJEzJ1mt6udD71WFD8SbxGFfun5Hg8PpvGEb038HA@mail.gmail.com/
> Signed-off-by: David Melikidze <mezigore@gmail.com>
> ---
> Changes in v2 (replaces "usb: typec: ucsi: Handle connector changes on
> unreported connectors", which Sashiko reviewed with 8 findings:
> https://lore.kernel.org/all/sashiko-outbox-273680@kernel.org/):
> 
>  - No work item any more. The Atlas firmware reports 1 connector but has
>    two working ones, so the connector count is corrected after
>    GET_CAPABILITY, with a DMI match for this model only, as for the Dell
>    XPS quirk. The events for connector 2 then go through the existing
>    path, with a real response buffer and the connector change
>    acknowledged together with the command completion, instead of a
>    second, parallel path. That removes the code the findings were about:
>    the NULL buffer reaching ucsi_gram_sync_control(), EVENT_PENDING left
>    set when the work is cancelled, the work queued again after remove,
>    the missing retry limit, ucsi_init() bypassing the handling, events
>    dropped while the read was pending and no connector acknowledgement,
>    the cancel order in ucsi_suspend(), and the bogus_connector data race.
>  - Dropped Fixes:, Cc: stable, Reported-by: and Closes:. This only
>    fixes the Atlas; I do not have an Aspire A14-61M, and Peter's thread
>    is only linked.
>  - Heikki, this is the quirk you offered, as a DMI entry for the Atlas.
>    Peter: GET_CAPABILITY on the Atlas returns the same value you
>    reported for the A14-61M (bNumConnectors 1). If your second port
>    answers GET_CONNECTOR_CAPABILITY for connector 2 as well (the debugfs
>    command 0x20007), the same function should work with a DMI entry for
>    your model; I did not add one I cannot test.
> 
> Not related to the connector count, as far as I can tell: after a
> charger was moved to connector 1's socket, port0 registered it (PD, 20 V
> 5 A) but the log had "possible UCSI driver bug 2" and "con1: failed to
> register partner alt modes (-22)", i.e. the PPM answered
> GET_ALTERNATE_MODES for connector 1 (partner recipient) with
> INVALID_CON_NUM. The command carries connector number 1 and is the same
> with or without this patch, and the same answer from the same firmware
> failed the connector 1 alt mode query once at boot on an unpatched
> kernel. I saw it once with this patch and have no repeat or unpatched
> comparison for a plug, so I do not know what triggers it.
> 
> Tested against usb-next e6fe05cfad's ucsi core; the base has since moved
> to 190437dbf8 (changes in ucsi.c and ucsi.h unrelated to this code), and
> the patch applies unchanged.
> 
>  drivers/usb/typec/ucsi/ucsi_acpi.c | 42 ++++++++++++++++++++++++++++++
>  1 file changed, 42 insertions(+)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
> index e685b65d06..c59619a22d 100644
> --- a/drivers/usb/typec/ucsi/ucsi_acpi.c
> +++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
> @@ -249,7 +249,49 @@ static const struct ucsi_operations ucsi_dell_ops = {
>  	.async_control = ucsi_acpi_async_control
>  };
>  
> +static int ucsi_acer_atlas_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
> +					void *val, size_t len, void *msg_out,
> +					size_t msg_out_size)
> +{
> +	int ret;
> +
> +	ret = ucsi_sync_control_common(ucsi, command, cci, val, len,
> +				       msg_out, msg_out_size);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (UCSI_COMMAND(command) == UCSI_GET_CAPABILITY && val &&
> +	    len >= offsetofend(struct ucsi_capability, num_connectors)) {
> +		struct ucsi_capability *cap = val;
> +
> +		if (cap->num_connectors == 1) {
> +			dev_warn(ucsi->dev,
> +				 FW_BUG "reports 1 connector, but there are 2, fixing\n");
> +			cap->num_connectors = 2;
> +		}
> +	}
> +
> +	return ret;
> +}
> +
> +static const struct ucsi_operations ucsi_acer_atlas_ops = {
> +	.read_version = ucsi_acpi_read_version,
> +	.read_cci = ucsi_acpi_read_cci,
> +	.poll_cci = ucsi_acpi_poll_cci,
> +	.read_message_in = ucsi_acpi_read_message_in,
> +	.write_message_out = ucsi_acpi_write_message_out,
> +	.sync_control = ucsi_acer_atlas_sync_control,
> +	.async_control = ucsi_acpi_async_control
> +};
> +
>  static const struct dmi_system_id ucsi_acpi_quirks[] = {
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
> +		},
> +		.driver_data = (void *)&ucsi_acer_atlas_ops,
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> -- 
> 2.56.1

-- 
heikki
