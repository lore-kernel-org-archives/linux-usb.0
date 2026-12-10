Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912702;
	b=LkE1lGSPCAJS7U0vt5Mr64FUV8fDZNtj5BLTIIE43LR/US0oXs0QXgRhCGSRBRtCqzUJ
	 x/sBn2h0KiIDcTXpLZVlRYFx06lxRxHVMV7mkD/IXSmSv3I3agV972OvicwkNntzH0M33
	 jRZ0KXTlmC+5A4sD3HTg+rdCRT6nr5s6ALeKeiwlX02e7J9meG+1wliqPRxxRi8SfQdWU
	 Nj7sPtJw766uFGLHhB7XIFOpxDE+ZVrUtuBSfwgS60Bndp+MV/6jv2hcPtj2LeTLvXM+U
	 YWWDoX7KJkRe0rAXouLhJAxVCww+7gd8r6N3rfKHZN2mL5/6GMwZ40UmKi5kVmTdy0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912702;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bvsrycwcp3ETyUlRd7zLuOGGY1DCsDELMKfPJbRaUoA=;
	b=DvGMeEfRuoSqPgLMSeRdebeOzrkr4xgoJ2CGcq33UXDYwiXgIbZSqJxTSCn2WTrZ2AiI
	 OiqB90FhtpI9SByOkbPm6AiAkMTQa3m6pfi7eQCQiKXWZ42H1ZzsGvCvAoPRXRwJhNGUK
	 3MYFJCtvtRx9MpgFDyYqTp9V6iXP1Y7jiKfWKTUrBVEpUyqxIYy5xRo9IMPkv/5Pb6sul
	 iOYkd7PqwLN9Sr9LQdPJqyzm4Y2zCtOIStdaidCk8xkFOVeNOie+0PFcj/I0vBU0zoVxu
	 aj9aJARq3LOzO5av0T/Ba7sHTJELVeVZAwa+5MIotC1LYPAh7JTnVa3bMxz+elaM6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ8CWblP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED6606A31D;
	Thu, 10 Dec 2026 14:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ8CWblP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AEA1F0092B;
	Thu, 10 Dec 2026 14:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912702;
	bh=bvsrycwcp3ETyUlRd7zLuOGGY1DCsDELMKfPJbRaUoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kZ8CWblPEY3Rq+1F8SxjCKyuX6V/wbqSjCCPx6q9g1WcK+KI0Qq++3F5nmqfeW2JC
	 1uVd1vwEhkM0BW2r+Bqx8zISFpRpafAmtJbMr41cJJmYWQyc527NX6dHKtgnwjOfld
	 HJwux/F7THkhC2xXp4MDCsHtXIZJIzVIv9ABsSU8b/KI7vNRzwFZGy6+H1QDz2fVP3
	 G1rgds98eY8Rv+tpUf9vfRlNTECjg6ywXPXLb0TVyKARp1g+yYXHQ4aVeGKnWqqr8w
	 JfWn0o10lnNUZSI3SrxG01IBKbm6CC0o6Ttjgggu1zIemviAQoPGmvPm957WO0qWJe
	 3wVbq0k49nySA==
Date: Thu, 10 Dec 2026 16:24:56 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Chunfeng Yun =?utf-8?B?KOS6keaYpeWzsCk=?= <Chunfeng.Yun@mediatek.com>
Cc: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>,
	"konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 09/14] thunderbolt: Make PCIe NHI support opt-in
Message-ID: <20261210142456.GD14338@thinkpad>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-10-chunfeng.yun@mediatek.com>
 <20261209061258.GC210128@black.igk.intel.com>
 <a6b3ef8ed1aef85fa421cb46792357ca9b591a51.camel@mediatek.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <a6b3ef8ed1aef85fa421cb46792357ca9b591a51.camel@mediatek.com>

Hi,

On Thu, Dec 10, 2026 at 07:07:24AM +0000, Chunfeng Yun (云春峰) wrote:
> Hi,
> 
> On 三, 2026-12-09 at 07:12 +0100, Mika Westerberg wrote:
> > Hi,
> > 
> > On Sat, Dec 05, 2026 at 04:33:34PM +0800, Chunfeng Yun wrote:
> > > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > > 
> > >  
> > > +obj-${CONFIG_USB4_PCI} += thunderbolt_pci.o
> > > +thunderbolt_pci-y := pci.o icm.o
> > > +
> > >  thunderbolt-${CONFIG_ACPI} += acpi.o
> > >  thunderbolt-$(CONFIG_DEBUG_FS) += debugfs.o
> > >  thunderbolt-$(CONFIG_USB4_CONFIGFS) += configfs.o
> > > diff --git a/drivers/thunderbolt/ctl.c b/drivers/thunderbolt/ctl.c
> > > index 965988b18608..96717a0a94b1 100644
> > > --- a/drivers/thunderbolt/ctl.c
> > > +++ b/drivers/thunderbolt/ctl.c
> > > @@ -9,7 +9,6 @@
> > >  #include <linux/crc32.h>
> > >  #include <linux/delay.h>
> > >  #include <linux/slab.h>
> > > -#include <linux/pci.h>
> > >  #include <linux/dmapool.h>
> > >  #include <linux/workqueue.h>
> > >  
> > > @@ -96,6 +95,7 @@ struct tb_cfg_request *tb_cfg_request_alloc(void)
> > >  
> > >  	return req;
> > >  }
> > > +EXPORT_SYMBOL_GPL(tb_cfg_request_alloc);
> > 
> > I think I commented this last time but we should not need to expose
> > these
> > to the glue code at all.
> I find it is called by icm_request().

Right, I missed that we have icm_request() using the control channel as
well. You can ignore this comment then.
