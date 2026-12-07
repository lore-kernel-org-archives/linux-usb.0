Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.193.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652488;
	b=sfS6DjZFZmAsqOhiGSFMOVsxOxzjUZF1BUguwgmnMQzneLjfANHOIUuxUSiU5YFOIlML
	 BxPkQ6nIP+SytpHTfLC2MEWWr91C1AOdKyz+RhuFmTupce3uXfcfpE7ZEAyIeEu7iecsh
	 oimnxzyCbILJ3So6WFWpCv5+d2hL75sG8+AT7cRfO3CrpO5WEYDCtvAGbkqdKSw00TSPg
	 OA19bM91daf5ZqnS4CQa1IHxfVjMX2ad+1wyq9TJ3WxuPw5HHmW2Mjje6I4uDmBpQpnwa
	 WHX2GCQbu1xx2zbOQg0aFi1wM/wx/ny/2LBsoyWWU7OdH4fLooVx5VXUzYhai1BPmYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652488;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Ru8a8MJPdYLeI9oocRAFKrSZirJOt6i3IjLkuGiW5fM=;
	b=muk2RNZC94ClVOqeGCemGp0ctpcluzmwElmeysqv8jQjMZ9ICSeWJ94eLcRn21GAi/r8
	 +GNcc2kwc/DLXiVjlJm+N/GBJI3wpILeLMJjDkwbeMymF870hG8Yzsr9I+l8thpN6NGga
	 eirjkbflQOUTUikDK6b47FmnR2tvtsCtEn/E7ZF3AZWQ2p7jBsz11wSwQmT4mQsmvmZbB
	 VgvIEY2xQoREKITxoiEXCz4FiJPFu89W9ea14FdAUpNYJ0NAJQampA0peIQT99cZoXMum
	 1pe45rRtP0kXxThm9/sFmdjk5yLEwkLaHkKCqFcMDRmR+Qunv12QF4/ff0KC0uOerMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=auroraos.dev;
	spf=(null) smtp.mailfrom=auroraos.dev;
	arc=none smtp.remote-ip=95.181.193.9
Received: from mail.auroraos.dev (unknown [95.181.193.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ED4606A31F;
	Mon,  7 Dec 2026 14:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01ED4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=auroraos.dev
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=auroraos.dev
Received: from [192.168.2.104] (91.78.12.19) by exch16.corp.auroraos.dev
 (10.189.209.38) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.1847.3; Mon, 7 Dec 2026
 17:07:58 +0300
Message-ID: <9eb5ddb0-4969-47b7-97cb-9e3c6d4b8320@auroraos.dev>
Date: Mon, 7 Dec 2026 17:07:55 +0300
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
Subject: Re: [PATCH] net: usb: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, Jakub Kicinski
	<kuba@kernel.org>, Peter Korsgaard <peter@korsgaard.com>, Simon Horman
	<horms@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew@lunn.ch>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	<linux-usb@vger.kernel.org>, <netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>
References: <20261206221614.307652-1-enelsonmoore@gmail.com>
Content-Language: en-US
From: Sergey Shtylyov <s.shtylyov@auroraos.dev>
In-Reply-To: <20261206221614.307652-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: exch16.corp.auroraos.dev (10.189.209.38) To
 exch16.corp.auroraos.dev (10.189.209.38)

On 12/7/26 1:15 AM, Ethan Nelson-Moore wrote:

> A few files in drivers/net/usb contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/net/usb/ch9200.c | 6 +-----
>  drivers/net/usb/dm9601.c | 5 +----
>  drivers/net/usb/sr9700.c | 5 +----
>  drivers/net/usb/sr9800.c | 5 +----
>  drivers/net/usb/sr9800.h | 5 +----
>  5 files changed, 5 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/net/usb/ch9200.c b/drivers/net/usb/ch9200.c
> index 5cd825f26420..b7aaab4c147d 100644
> --- a/drivers/net/usb/ch9200.c
> +++ b/drivers/net/usb/ch9200.c
> @@ -1,10 +1,6 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * USB 10M/100M ethernet adapter
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied
> - *
>   */
> 
>  #include <linux/kernel.h>

   Please consider using --no-git-fallback with scripts/get_maintainer.pl --
I don't see what do I have to do with this patch (other than sending couple
patches for this driver earlier).

[...]

MBR, Sergey

