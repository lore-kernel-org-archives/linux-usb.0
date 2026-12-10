Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940973;
	b=RBwqa2TYdQQ+TcfxJNmsq/Kug/y+LpAMY24DZApj5oQ9fakk3hrXQ5lYcgykztGhSdn4
	 UA1GfR/DjQAnsujC0GSWQ9JvNjz/rVjj6XL3/2sjQUm4wGRx1E+BM+fCJlDCsQ3yPF8YW
	 5NZCXgDoU3Cr2wveEG0dpBmu+EO7/04Ob1tH5B8LHDMugWny4ZK/ek2tYRf9cVYzlALH+
	 5IzSIAwOiZS0ACY+9PDNSBRGqlnHlTJOa3he5Wf5GaveX+r0TDye/ufWlKFzMRzk+cN8Y
	 5sDt3EktcrR83GnNT4ScFQ6vSe4qoZBXu88FE95rMhujPK0PZQ7SWb11wRWXfESkg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940973;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hwzFFEzTADMZzm9jDmU3nz7fSFMTXyAihZ8JpPbomM0=;
	b=P6EW3nqfaTY48S4C9nYJhxoIQq/9Hca/puevP0c4MXbaDxpqtw56M37BvSO+Jqt3xyak
	 YNd3UgbuYq+FDNxn/Bc5gAkvEIcW+ZGhE+Bx9pJXdvVQ8hJLLu4gjwwF5ifnlRgkUsHGi
	 QIL552eO7sEBoY5mY2iLYx++XFxyN0+jg0KLejXZC7Tnhs3H9WhJp6ozKGFD7mR++XrHZ
	 8Vo7PaBI6lVrG+4JZyPOPoV5hPWLrS1+DcdHBC8+59bkiVdwCeFCNEdNxvpJoKPSchV6q
	 iaVqbOaHBsDdHWv6hTxeHvvSppzdS/VV1zO+aIwt2sWGIOeh7S0ag7ZRv7s4rPvTPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W8T8YqI9;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CF8606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 22:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W8T8YqI9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796940972; x=1828476972;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=2q6DrHpnnTqM0zI8DUfpzOVCOvFQfB3wYOBJpfR/GDA=;
  b=W8T8YqI9+PGU7jqc0x9LsdR0xF49lE3n9bDIhLyfhpueJc6Qg/QIlf6a
   PVUb6tW4qk6vfevV18hMTprzgQhTrZPfSR5Cycs0BgAQta9kbOcOAaEr2
   022DA1/buvSU9wZ5U6C2tN50rY6bDJjMG/pF2fhyhpM2t6N+e6HSUNLz8
   O+RD8EeXwcXaYGEDo4MxTEBcKEPAw0Vt4fCC3adgZD7bFs7kOWQvnPPWP
   2pSP6iocGjIPJWxon5BWgIJIq0hoQDKyv4DLCr49X4U/nWMbwUIHvXKao
   TTtX0TpqgFZ0kx6Vm+w12N5S0XGzmz4nCiEBq+z6D6V+yj1LpttoFa1aC
   w==;
X-CSE-ConnectionGUID: +DuylrptScOhlKEHreOvuw==
X-CSE-MsgGUID: YI60eBawSJuGMX3yyYqSFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="98948"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="98948"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:16:11 -0800
X-CSE-ConnectionGUID: DoOhgiH/RTK3NSKvDYr7Mw==
X-CSE-MsgGUID: hbtllqqiSz+icXOJ40De5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7184851"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO [10.245.245.243]) ([10.245.245.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:16:11 -0800
Message-ID: <cf3263a1-ffc9-4e4b-bd4b-d53498b388e5@linux.intel.com>
Date: Fri, 11 Dec 2026 00:16:07 +0200
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] xhci: skip configure endpoint when dropping
 endpoints of a disconnected device
To: Henry Tseng <henrytseng@qnap.com>, sashiko-reviews@lists.linux.dev
Cc: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
References: <20261208102213.14704-1-henrytseng@qnap.com>
 <20261208102213.14704-2-henrytseng@qnap.com>
 <sashiko-outbox-256218@kernel.org>
 <20261209101817.17330-1-henrytseng@qnap.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261209101817.17330-1-henrytseng@qnap.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 12:18, Henry Tseng wrote:
> On Tue, 08 Dec 2026 10:42:23 +0000, sashiko-bot@kernel.org wrote:
>>> xhci_check_bandwidth() already returns -ENODEV without issuing the
>>> command when the host is dying or being removed. Do the same when the
>>> device is in USB_STATE_NOTATTACHED, which usb_disconnect() sets on the
>>> device and all its children before their endpoints are dropped. The
>>> caller runs xhci_reset_bandwidth() on -ENODEV, and the rings of the
>>> dropped endpoints are freed by xhci_free_virt_device() after disable
>>> slot.
>>
>> [Severity: Low]
>> Is the commit message accurate about xhci_reset_bandwidth() running on the
>> disconnect path?
>>
>> usb_disconnect() calls usb_disable_device_endpoints() ->
>> usb_hcd_alloc_bandwidth(dev, NULL, NULL, NULL).  In that !new_config &&
>> !cur_alt branch, usb_hcd_alloc_bandwidth() ignores the return value of
>> check_bandwidth() and returns 0 without calling reset_bandwidth(), so
>> drop_flags stay in virt_dev->in_ctx until xhci_free_virt_device() frees
>> it.
>>
> 
> Right. After reading usb_hcd_alloc_bandwidth(), the disconnect path is a
> special case. When the configuration is being removed, it ignores the
> return value of check_bandwidth() and does not call reset_bandwidth().
> The sentence in the commit message was based on the comment above
> xhci_check_bandwidth(), which doesn't hold for this path. I'll fix it in
> v3.
> 
>> [Severity: High]
>> Can returning -ENODEV here defer ep->stream_info teardown to
>> xhci_free_dev() and call dma_free_coherent() in atomic context?
>>
>> Skipping the rest of xhci_check_bandwidth() bypasses the unlocked
>> xhci_check_bw_drop_ep_streams() cleanup, and xhci_reset_bandwidth() does
>> not free stream_info either.  If a device with bulk streams is
>> disconnected while usb_set_interface() is running, stream_info stays
>> attached until xhci_free_dev():
>>
> 
> This is not specific to this patch. xhci_free_dev() already frees
> stream_info under xhci->lock when it is still set at that point. On the
> disconnect path that can happen without this patch, for example when
> xhci_alloc_command() fails in xhci_check_bandwidth().
> 
> Should this be handled in a separate patch? I don't have a clear idea
> yet of how it should be fixed.

yes, xhci_free_dev() should be reworked to locked vdev 'detach' and disable slot,
and a unlocked free vdev part. Something like:

xhci_free_dev()
{
	cmd = xhci_alloc_command();

	spinlock()
	slot_id = udev->slot_id;
	vdev = xhci_detach_virt_dev(udev)  // clear vdev from xhci_>devs[slor_id], sets slot_id = 0, etc
	xhci_queue_slot_control(cmd, TRB_DISABLE_SLOT, slot_id)
	unlock()
	wait_for_completion(cmd->completion)
	xhci_free_virt_device(vdev);
}

I'm looking at it, but patch started to grow too much.

Thanks
Mathias

