Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444273;
	b=gIYiniHrzGI0jhM8GUpTsy0i1ZwbNk/+rlVUAR/txKNLFsjxz90+KDGyPhxDQXNC56I1
	 ce6RXN8ppCyVlis26F1sKfrvQkDabKz2ynNd+LuWbDJpxW6i6v965jHTsfJj7nq1B6DpL
	 XH5LOUZYB7Hxqu2A+ZCpoD7JBHQPiOBAoePexgVG7zySWnZtsM7hI5JWXGqWIpp549b4w
	 EloeisxeAWV2d3JVPsu5yjUGPDE7I2y7x9UO+uRmnLLdISdOFwPq3qbuEudz9ihBUyMzW
	 ye344rlXAUc6sOubyep9nW4yFpZbmUfmk1DBBeuN4+XNTKSLXalC+r/yUR0Uf4QkaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jJDeijhwpzcb8vTf72Xj0miUEX5Md0pYtkK9YBukmm4=;
	b=o5VgOcWvIAGHn0O3FZVbqNYb+ZuPYr4gsqvSOKE5Cq/QOvB68hJ2g1TaqARfLnT6LCcF
	 OFf3MQwW8kaGGzdcEOkB/N+wPOxI2RSGTQH8EhzN0fATbQcgvCg0EaPBTRqyC4PzWGhND
	 FahTg3kXBtoWnBLWEvrqDb1/dVRl4WaT4L89AIrzD6dLfGEHCK9ZcBcGadktdEUuA6k3a
	 beH3xJfBXPeuHJP2t77o/2jEy0OU25vfJ04ciJjrDgBPayFAhTTyDkzgtmP/DSi1kzwGt
	 ZYk6rJPj/AmIv4tCSo8GYj3LkbPOjBM6w4r9vKQkI3VYJxv1rtcusU/eRJb3v1qfa1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVdGy7fW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E563C606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 07:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVdGy7fW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7A31F000D9;
	Mon, 28 Dec 2026 07:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444272;
	bh=jJDeijhwpzcb8vTf72Xj0miUEX5Md0pYtkK9YBukmm4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iVdGy7fWesAx81uUDohi1+YXFWafGAEv2icWTVV8tQ4TMDNOyJlTrOeDi4y9RD6MH
	 qoUT0mAH6U0zAOntsVdbfB8ixS5bARG9E9c9b9BvmEADrTn5q4/HyfQCJx437UXmQA
	 6D21n5OFshnuStjDbFZzbrRo8cHIF/9E+PjgxVuhDe3kHGywghVkeWhdq25Jg20lRb
	 Kjxr0N92DZ6MymWxX4m/eIYnxeFya3iibIJvTfi+8AFUVsg+kKqy97kg0RdoJfq0Gf
	 mWU4tsFkjBAWHttsulpj9HDSmcFTvMqma0b2oyiLjvGmZ8BTxWAjes0n7BJxu9Jcuz
	 lvcb9vSbKbNWQ==
Date: Mon, 28 Dec 2026 09:51:07 +0200
From: Mika Westerberg <westeri@kernel.org>
To: "Hu, Yuran (CW)" <yuran.hu@hp.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"chunfeng.yun@mediatek.com" <chunfeng.yun@mediatek.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"Gagniuc, Alexandru" <alexandru.gagniuc@hp.com>,
	"Yu, Zhiwei (Thin Client Linux)" <zhiwei.yu@hp.com>
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Message-ID: <20261228075107.GA4549@qnap.lan>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261218130623.GA13546@qnap.lan>
 <MW4PR84MB1369EF0EA3CEE406AF8BB3A5EF592@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261221131824.GA11385@qnap.lan>
 <MW4PR84MB1369C866E77FF3D6073D9F6DEF27A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261223150709.GM167635@black.igk.intel.com>
 <MW4PR84MB136932B2B927D738355217BFEF26A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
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
In-Reply-To: <MW4PR84MB136932B2B927D738355217BFEF26A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>

Hi,

On Thu, Dec 24, 2026 at 06:40:36AM +0000, Hu, Yuran (CW) wrote:
> Hi,
> 
> > Hm, the link should train at Gen3 (20Gx2) on Intel too. If not that
> > typically is related to the cabling (but could be also related to
> > retimer firmware) on either side of the link.
> 
> The t660's USB4 port is designed for 20 Gbps (10 Gb/s x2), so it cannot
> train Gen3 by design. It is not a cable issue. I don't have another Intel
> machine with a 40 Gbps port available at the moment, so I can't give a
> like-for-like Intel comparison.

Ah okay then it's fine.

> > BTW, you can also enable dynamic debug via sysfs, see:
> 
> Thanks, I used that this time.
> 
> > I wonder if you can test the below patch with tracing enabled?
> 
> I applied the patch unchanged and ran the test as described, on the AMD
> host that shows the failure (HP EliteBook 6 G2a, Ubuntu 7.0.0-48-generic,
> HP Thunderbolt 4 100W G6 dock, NVM 45.83). The module was built on the
> host from the Ubuntu-7.0.0-48.48 source for drivers/thunderbolt. That
> source differs from upstream v7.0.14 in several files, so I used the exact
> Ubuntu one. tbtools is master e1fea4a97733.
> 
> As a control I built the same source without the patch and did one s2idle.
> The failure reproduced: nine "link is not up" samples, then "lost during
> suspend", and the dock's USB3 devices disconnected.
> 
> With the patch: I unplugged the dock, swapped the module, enabled dynamic
> debug through sysfs and enabled tracing. Then I plugged the dock in,
> waited for it and both 0x1da0 retimers to enumerate, and did a single
> s2idle. The result was the same: nine "link is not up" samples, "lost
> during suspend", and four USB disconnects. I only ran it once.
> 
> The trace (tbtrace dump -vv -H) is here:
> 
>   https://www.swisstransfer.com/dl/01a2a6bc-3439-7cf5-8604-7494515786d3
> 
> It includes the kernel log, which also contains the earlier control cycle
> (marked "control-stock"). USB serial numbers are replaced with [SERIAL].
> 
> SHA-256 of trace-goat-patched-sanitized.html:
>   5b0a5b5e383101140aa393cc06055ef975ed439152e77d78d452b8565f2c311d
> 
> Let me know if you want more runs or different tracing.

Thanks! There is one additional "oddity" in the trace you shared. The
driver issues the Get NVM sector size and that does not get response
from the retimer although that is required operation. Let's try so that
we skip that part on non-Intel retimers as the hack patch below. Can you
try it (just that one patch)?

Please pull in latest tbtools changes, I added there a way to capture
the whole state with the kernel logs and registers. You can remove any
sensitive stuff there again.

So these exact steps:

1. Boot the system with this kernel change, nothing connected.
2. Enable trace (this will also now enable dynamic debug of the driver)

  # tbtrace enable --dyndbg

3. Do one full s2idle cycle and wait that the dock is back.
4. Disable tracing

  # tbtrace disable

5. Take the state and send to me:

  # tbdump --export state.json --all

The hack patch is below:

diff --git a/drivers/thunderbolt/retimer.c b/drivers/thunderbolt/retimer.c
index 884575e379b5..313ed8d2078c 100644
--- a/drivers/thunderbolt/retimer.c
+++ b/drivers/thunderbolt/retimer.c
@@ -421,7 +421,8 @@ static int tb_retimer_add(struct tb_port *port, u8 index, u32 auth_status,
 	 * Only support NVM upgrade for on-board retimers. The retimers
 	 * on the other side of the connection.
 	 */
-	if (!on_board || usb4_port_retimer_nvm_sector_size(port, index) <= 0)
+	if (!on_board || rt->vendor != 0x8087 ||
+	    usb4_port_retimer_nvm_sector_size(port, index) <= 0)
 		rt->no_nvm_upgrade = true;
 
 	rt->dev.parent = &port->usb4->dev;
