Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582254;
	b=3pcBVg4FxoSwQzDu5pshBz0A930+rE2NCrgdbyTRYZycFXawH/6Qkj5feDPi6wm9PeBr
	 D34o6zZCGgdmsKitUTI4Mu2tymUGVhDiTZTs4HP7fvYZXor8+nm7qxiVp/89Jc/sud07L
	 /Nke9HQ0rKB+VkN3gm13H0Rmwc5Ry79ibnEG5hzr1iZqOK4pmqhNEdXUZNbpPoDlhP/X9
	 UGBfAzqLm2vuzVD5W6IIVTAh9LQqqVsNIzVkO51FyS1aqklxl1CN2unnYmLqmMp0vB//H
	 W7fku+uy8/n8ILEgjIj6zdbRQj7cmjVAbUu55dg/YF8Wg8W3kX87skCmN+cuKMfqzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582254;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=vZsUNLk5FQkbos3MVOkoupuOesFdKfLDm0YbTgfnOaQ=;
	b=5k83Ntouu2FK9Gy+/a1MWeuCUAqM5I38oUnRijEAxPbhtBvbo7zOKigrBxqu0H9K7QL9
	 Q88iBi/HPoFJB+o1tqJwUW4Ma1NyePxuRz6+13NnJd6ohgYMCual5ZiaGGZu/8XBxxb7z
	 rdZBZPhAnbusDPVj0dLwUumVWqi+FQoJtQcMmCNKbz2WhKYVg3xNuurifisGBa4SyKsRq
	 HW+4piRyO3XLdOJCHNFyxWhMnJjgVTuLwEMQb8+PzIB9e8A2jqeZiRoJiEjijp5gUhfHh
	 DOnziA/XXr9N4gzLZarnlM+ZXAjN3D30trqexV8Vp4LijCakTPQ++2IEMC2sBGeTB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IQrg5yIa;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FAA606A687
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 08:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FAA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IQrg5yIa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797582254; x=1829118254;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=vZsUNLk5FQkbos3MVOkoupuOesFdKfLDm0YbTgfnOaQ=;
  b=IQrg5yIa5Zo9z5rNYtkPP+pCD06VT/pwPDiQVy+a1Cihinc2cLxUD5rK
   NUfLGWARMNnKQVyTTfG3Jok5Ieg+wgeagOmAUrIa4lMBS+q9vjuhKDu1V
   kQQYy2xD9s//T5dVrvm+x804AQ1GW2K4IheYofo9IgJyegAI0Pwg2uIBy
   aGvFLPkbMDorJPUxHOHJje1LyevJGxWVfYwMVfLW/8q4P38zh94Pstmrg
   a+BanBnaph7o8rAtROSqeb8/wtoDhKNQJC8GK9UVRJICw4OW2WMxm2HGB
   YZJ7UjU8Puw2pFzbu+Gij8xFObVzffBMFR2o8n9/1S+qNSvo/sBEWuIFg
   w==;
X-CSE-ConnectionGUID: Yrv53zYVQoGMmDQlorASug==
X-CSE-MsgGUID: R17+KX4ZQny12TIpmX5WdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6738514"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6738514"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:23:40 -0800
X-CSE-ConnectionGUID: 2GmNdt1/S5qYJ9B+kzfn7w==
X-CSE-MsgGUID: Pc4auswiQrmoFSCUk6Bkow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17689608"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 18 Dec 2026 00:23:38 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 86A8099; Fri, 18 Dec 2026 09:23:36 +0100 (CET)
Date: Fri, 18 Dec 2026 09:23:36 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261218082336.GA167635@black.igk.intel.com>
References: <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>
 <20261216072201.GJ210128@black.igk.intel.com>
 <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>
 <20261216121328.GL210128@black.igk.intel.com>
 <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
 <20261217112803.GN210128@black.igk.intel.com>
 <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan>
 <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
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
In-Reply-To: <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>

Hi,

On Thu, Dec 17, 2026 at 11:24:05PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > What we can do still in your case is to check the traces if there is
> > something we are missing. You can take tbtrace from [1].
> 
> Here they are. Stock 7.3.0-1004-oem driver, both machines booted with
> nothing connected, tracing enabled on both, then one plug. It failed on the
> first plug. unit1 (ms after the hot plug; unit2 is the same within about
> 2 ms):
> 
>      0.0  Hot Plug Event
>      0.6  ENUM
>      2.2  PORT_CS_1 0x80120408  read, retimer index 1
>    103.1  PORT_CS_1 0x02120008  No Response
>    103.1  LAST (PORT_CS_2 0x5453414c), PORT_CS_1 0x81120408
>    121.9  Hot Plug Event with UPG (unplug), while 0x81120408 is pending
>    604.0  still pending; "disabling sideband transactions"
>           (PORT_CS_1 0x81220408, retimer index 2)
>   1104    that one is still pending too; "no switch found"
> 
> There is no further Hot Plug Event after the unplug, on either machine.
> 
> In the runs where the link came back, the second hot plug arrived about
> 165 ms after the unplug. Here the sideband transaction that was cut by the
> drop is still pending at that point, and stays pending for about 480 ms. So
> our guess is that the pending transaction keeps the port from seeing the
> reconnect, but the trace does not prove it.

Thanks for the trace. Indeed it shows that the "pending" bit does not clear
as it should. The actual issue is the unexplained unplug that your board
sees and for that I would check if the PD firmware is up-to-date and if not
try to upgrade it.

We can also try bail out faster if we detect that the pending bit does not
clear during retimer scanning but not sure if this helps in you case if the
sideband is stuck.

Can you try also the below hack patch? Please take traces again and you can
use the loopback no need to connect another host. If the problem still
happens check the pending bit with:

  # tbdump -r 0 -a 1 -N 1 -vv PORT_CS_1 

and also the adapter state:

  # tbdump -r 0 -a 1 -N 1 -vv LANE_ADP_CS_1

diff --git a/drivers/thunderbolt/retimer.c b/drivers/thunderbolt/retimer.c
index 9be0fd7fbe01..bf66075e9ed4 100644
--- a/drivers/thunderbolt/retimer.c
+++ b/drivers/thunderbolt/retimer.c
@@ -191,10 +191,10 @@ static ssize_t nvm_authenticate_show(struct device *dev,
 	return ret;
 }
 
-static void tb_retimer_nvm_authenticate_status(struct tb_port *port, u32 *status,
+static int tb_retimer_nvm_authenticate_status(struct tb_port *port, u32 *status,
 					       size_t status_len)
 {
-	int i;
+	int i, ret = 0;
 
 	tb_port_dbg(port, "reading NVM authentication status of retimers\n");
 
@@ -204,9 +204,12 @@ static void tb_retimer_nvm_authenticate_status(struct tb_port *port, u32 *status
 	 * device instance.
 	 */
 	for (i = 1; i <= status_len; i++) {
-		if (usb4_port_retimer_nvm_authenticate_status(port, i, &status[i]))
+		ret = usb4_port_retimer_nvm_authenticate_status(port, i, &status[i]);
+		if (ret)
 			break;
 	}
+
+	return ret;
 }
 
 static void tb_retimer_set_inbound_sbtx(struct tb_port *port)
@@ -528,7 +531,10 @@ int tb_retimer_scan(struct tb_port *port, bool add)
 	 * Immediately after sending enumerate retimers read the
 	 * authentication status of each retimer.
 	 */
-	tb_retimer_nvm_authenticate_status(port, status, ARRAY_SIZE(status));
+	ret = tb_retimer_nvm_authenticate_status(port, status,
+						 ARRAY_SIZE(status));
+	if (ret == -ETIMEDOUT)
+		return ret;
 
 	/*
 	 * Enable sideband channel for each retimer. We can do this
@@ -543,10 +549,13 @@ int tb_retimer_scan(struct tb_port *port, bool add)
 		 * port).
 		 */
 		ret = usb4_port_retimer_is_last(port, i);
-		if (ret > 0)
+		if (ret > 0) {
 			last_idx = i;
-		else if (ret < 0)
+		} else if (ret < 0) {
+			if (ret == -ETIMEDOUT)
+				return ret;
 			break;
+		}
 
 		max = i;
 
@@ -562,9 +571,13 @@ int tb_retimer_scan(struct tb_port *port, bool add)
 	/* Add retimers if they do not exist already */
 	for (i = 1; i <= max; i++) {
 		struct tb_retimer *rt;
+		int cable;
 
 		/* Skip cable retimers */
-		if (usb4_port_retimer_is_cable(port, i))
+		cable = usb4_port_retimer_is_cable(port, i);
+		if (cable == -ETIMEDOUT)
+			return cable;
+		if (cable)
 			continue;
 
 		rt = tb_port_find_retimer(port, i);
@@ -572,6 +585,8 @@ int tb_retimer_scan(struct tb_port *port, bool add)
 			put_device(&rt->dev);
 		} else if (add) {
 			ret = tb_retimer_add(port, i, status[i], i <= last_idx);
+			if (ret == -ETIMEDOUT)
+				return ret;
 			if (ret && ret != -EOPNOTSUPP)
 				break;
 		}
