Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266657;
	b=qzfd/qBgdMOG3Af+wDFeNkiJvB1FnPSwmF0nNvwLlQ639lijapwZ2ehbbcXyqsUK1GOm
	 NvjNMJ9FnppSQxAPdySUiIDqmBrQtJJjhaP/HpeHaaZvihG8qYl0k0m3/sLo7rZ/OOiVn
	 SxudgT7ozBlcMEjcxSR7R7KiNrsuWOEWzg7IMrRqbuZ1JUvhVc+mX64BiQA0WGc7Prd4w
	 scic7VrskBjtr+EOd0QdeRAcaQBe4fYM0T5mYhmHuio0RFOqnsQyMhsktehlORp6yEOqj
	 /pNrls6SIdIhAqimas0rwifGU3BstYN0O5/LZVZdex0cQGuo4DdcHfvZFagGzwNd38w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=I3qI+RK7UaPZhFB1/HMoloALSGBVZA7vV/4Fjfm1YPI=;
	b=Aohx4PF1pJ+ZTH0uVCAfxsm/qdpx/1PUj7kEA1goaqDmlAwvlxUEcnH7UaQRZtxr4OAp
	 CAE/YojRkuQy6YWApzuQs3KZYatXq4pckEy5TBmvELI5HrHGcdwjZxYms/G7c+chC9U72
	 052rpDhY6Md4liizH0rcjF8/t5NMKVKQQArbWDO8/2XePj9RxhiumfgyuqKLaFavpuksK
	 bn1juqi+gtJUAq+UI4QYyl12f3PozBL2gWxq2zvFbKWaCqgSX7UO3b8kDhKX4wU6ZZN6p
	 QSkgUZ86M6389BL+m9rB5dE+ed62Xp7IgPzzdTAlNgZ/AT1u73Bpsql+Lx4BBtuxSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RXpC5bUO;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889B2606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 16:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RXpC5bUO
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92123971d1bso29635306d6.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797266656; x=1797871456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I3qI+RK7UaPZhFB1/HMoloALSGBVZA7vV/4Fjfm1YPI=;
        b=RXpC5bUOdaXUPkj0QZDbOWuYcWwiAnrS03pzR6Ob1imxAHRLmep4/+9/W/V91GYcQX
         9y7XIAC3mh5qFwEMWvKU/ZlAD9pJV88dBLH0+enq34nYix+N68xciKYBcMEOuUlIaklR
         ZUakAX+TnjZGkvlz76AVa2VlQwrl76+PM9+cumqn9JStMOarWYE1zXyD9YZ06Nr/qOzL
         XrHWsQJhB2pC9Cdm68PLT1Bf9dDaQHmbm4kpzB9tA8y657OOM+AcQRJD/DC2nqb59OgN
         S4sZHTjLvba/o89CfLK8UGPqUnlhP9xt3IFwMDSxXEIT2g1qyj8f3n+45Jm/GvqzDpbB
         QJbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266656; x=1797871456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I3qI+RK7UaPZhFB1/HMoloALSGBVZA7vV/4Fjfm1YPI=;
        b=rJsh3KN+4iHzwPPHMi4yPwBuVMfKVJ97jTWtW0J1jDd6D/5wXtubLopq7y8JN5yqq6
         zcFkxv2JQY6QBrs9ZHfy1k8rSRCE9rkMwEhGzg55EYyEYI2eR63AgtlNjqldxSaxtu5F
         +lw0HA6CXWNnFJL+nOxxl50Igr4x+dCVFiQ35KqeafzOP0Z7WdQ6I5oRRg2Yf+oSQaXN
         RWUW2KCyTeZqmnnJ44rSQz13gllw1BP6y29oa9PK9Y8hj9ovpdjVZGxuBpnZsvR08Ze6
         eQgwhQtvsLq1CzvKB9nWFFcNznOPLTz6JP70OEFRZv0NkZzTy8XKXxzmVgysvAbXjny4
         vtsQ==
X-Forwarded-Encrypted: i=1; AL+hErH3H4fDTBdBcBM+4d1cAMvdIiYXUz99ZNERwbwl/tBRMjgpfNvH1F/efOBX5GITjZhV1j3eKGzil7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPVIm81vLWIrw5AtY9wqKWAsbbaZKjEBHhMOaqpM+ryou/9vlX
	UusLWhlNAoOrZPHnCzOLtvWIVVi43u1Y4L2Lntua9yXb6JZPiQd1a0e2aWWRjo6orw==
X-Gm-Gg: AZFdTZd3g2mNywmWjVg5r36fY1xQTEMpNSU92SktU2vFQgjnz9Poaus5JZ0yhA7et8k
	ORmp+Age37xY5QhcAkajLtIYjq0e3l7mDPwfFECjZX79RVgpqSjpU4LfMBo5ZR/Z5sP+OBWq1y5
	Q5sDvITvUHonn82YtgSPEov1EhUexQz1MlYW8EIGZzACrt6lZVx6kiN5fuisg3nmjR/4ST4ZM/J
	xrJmfJJ+lOVX+ZDtqM2b+v6vfYUzrXprpo29oaoNSm5Yryq1jpy2JathyPmenjMLzJtAxp9+vGP
	yMoLzsGEPVNlvXuvZ2Q3avvq/6KNrcvtg6lrutMTM8LHLyfFH0CBY5Xs2ubZ7zo3khZCXx62y2X
	/RusLQFQ+hwoEve/25RWil+xN78bKa7z4GtRnedz8MEf+3Om/UjMCrzXI1IK1mt0LBsvpeU+99k
	0UvWN6gxajM2Tk9hEuqBwNDqXAxmoaJj7CyMo3ML6v2UF4QT2GRWFRngZ+MpfTwv+ml7GiGMI+S
	7aTykcprL9XncA2N6MQYda0fgm5BIc7jHqIBzqI5csTxSr6sCB3pv8lhuHyI+qxdJA4GCPIJDYg
	xhvkZ0vMY9V5hrg8wZtr2XaGr6k5j1WU1f5NfnEQRIw39zpz2ChgL0J0jZ+jLHZfRtwV
X-Received: by 2002:a05:6214:328b:b0:921:e107:72b with SMTP id 6a1803df08f44-923f5e70ecemr138363266d6.47.1797266656305;
        Mon, 14 Dec 2026 08:44:16 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407b9543dsm38949986d6.14.2026.12.14.08.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:44:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:44:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Michal Pecio <michal.pecio@gmail.com>, Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <45962665-37f5-46de-9b45-7344da75962e@rowland.harvard.edu>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
 <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com>
 <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
 <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
 <CAJVRaEUc0dVvgOXzK_DhYedUOrQKmpO2vCTvaQPbpMxU3toopg@mail.gmail.com>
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
In-Reply-To: <CAJVRaEUc0dVvgOXzK_DhYedUOrQKmpO2vCTvaQPbpMxU3toopg@mail.gmail.com>

On Mon, Dec 14, 2026 at 05:20:56PM +0100, Mateusz Sikora wrote:
> On Mon, Dec 14, 2026 at 10:46:09AM -0500, Alan Stern wrote:
> > Actually, I'd really like to have the unlinks done in reverse order
> > starting from the last URB submitted (which means adding that extra
> > argument).  Anything else just doesn't make any sense.
> 
> Before I add it: usbcore already knows the order, as
> usb_hcd_link_urb_to_ep() appends each urb to urb->ep->urb_list, and
> once all the urbs are blocked that list can only get shorter. A small
> helper in hcd.c could take the order of the array's urbs from that list
> under hcd_urb_list_lock, and usb_kill_urbs() would then unlink them
> from the last one submitted to the first.

Things get a little more complicated when the URBs don't all go to the 
same endpoint.  But that's all right; there's no guaranteed order of 
delivery relating URBs sent to different endpoints.

Also, note that you must not hold hcd_urb_list_lock while unlinking an 
URB.  And while you don't hold the spinlock, list entries can disappear.

>  That would be exact for any
> submission order, including after a throttle, where both drivers
> resubmit the free urbs in array order, and the callers would not need
> to track anything. xen-hcd and oxu210hp-hcd do not put urbs on that
> list; for those the remaining urbs would be unlinked in reverse array
> order.

Okay.  If those two drivers don't call usb_hcd_link_urb_to_ep() and 
usb_hcd_unlink_urb_from_ep() then they already contain bugs.

> Would that be acceptable, or do you prefer the extra argument? With
> the argument I'd also make both drivers resubmit after a throttle
> starting from the urb after the last one submitted, so that it stays
> right.

Either way would be acceptable, if you can make it work properly.

Alan Stern
