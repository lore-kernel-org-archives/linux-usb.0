Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228675;
	b=i9ObKzVA1xjebcIx6hUqK68xSDS2XHcDzPM7d4Aur44bWSju0UrSh3X2pZwG8MHDC8l/
	 CkUNVKrV4Z0NUOheLgWLTntfZGxDKh6/ylE+WBiRky8H8CEDifnsnMWocUFe0aKW3HRBC
	 C1LvrIQ3YeDuO2k4pSXbfNirc5e505wRAMIoy8f1vZ+UmST+dbguWgjMIEkmA92kiDPyR
	 EX2wqmcIDEXFKLT/2RlI9MMRvEqcT/A2ctpg4Yqh33u3/ePuvhPFzZz38pib3wKPzDydN
	 D//ycKlNo0zbrijnVBOseNNplyIDmS66lOT8FjTpgCZvnZVTFew2RJs5lAcjxEkcHvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tNBr1PVbBiHiwmf1VKMbE2TADQ5RwWXJbMu0/T8Bhfk=;
	b=zelxgQ3DceMH3ZzIUXrupkwurF9COu7ue1WhlkOTTGFr48hJKDNv9tdvnF4ahGUOaHt3
	 f29REXONtWTUWIGNaL04TNNLyhf764JB2C6S1pjHGGyuvhcsgGo8gusLpJ02uHDMRIElv
	 TIs+cOt4DEYxfpke37U4xX1JzfrTmXxhize7r+ige6RQhjIGFAe14qIyNKQ9XHuCuH3/X
	 zXvfS8Rpe53S1bKV/6pTt60bVHk3cE+nPtW3jiieqsN2PVTI7wdKqR6qjO4XXFp2XkJqH
	 Dd89F4JC4xD0kvrCrRUBRqRRs+LC8IN+/wOQ4tQ3YIz48HhCZGfzENbx6gS8q+uXHcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHLj7L4s;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7A9606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHLj7L4s
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7607efdb3so33172675ad.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 11:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228674; x=1798833474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tNBr1PVbBiHiwmf1VKMbE2TADQ5RwWXJbMu0/T8Bhfk=;
        b=pHLj7L4sjEKNkpgABYdlXUWsopOjv1EzJmjUaLkHfdNcjC6cDNylGEkl+t+BmtDugt
         e1YFEqu1cp5tH+ZD+sVX0SFKAc9VB++LXKXpYPdekP+Edhfqw7g+bKryFY46NZHz8kFG
         9dBHyC8RL9Aw73XuShFJ2oZg7buk/0AJF3M7OuHpTiT3AsOhTJrKE164IRnNgKJq5/4y
         u+tvVg1mHTi5PVZaOXfhTFRXWkMxYR6oxDWYJ/oaeL5+KsYNISoUlQBnHNJBS4xP5hKt
         AXZCbJ0MAtK9SmuP2iYBAnwDTeTp4vQQIifNRrbkHIKtBXbCFBx051hYOolw5X5m9XGT
         UfCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228674; x=1798833474;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tNBr1PVbBiHiwmf1VKMbE2TADQ5RwWXJbMu0/T8Bhfk=;
        b=WQ1QffavKAjABm3G3bWwEPGh8+kpOM4ZP/YHMnRy8eMVu2s/BnzGe+1q8JB7G5Ek01
         JkU97RdVxI+/UPh0LSUuu1BzAugJGqPfVXjgb/rd3u1925rns/hY3JjPltFyST9Saha1
         QIVQo+4y60EKc2Sm9COKElTXHDpVDoS894lVmrvTJvgLxJLwMuse/SR2Lgrsmhq00EzV
         0aXVqg2ELLOZQWiN7P82EoTvuKz7HTyma6xa7ge2Rr4mPoRBlT36bpw8w7TUVX4BxGgu
         JhEE5yY1hd5hJWndphY8pqIBPbFPpVlGhXo5PjTVaBOToXVQ9aPhC/IZcnlcsQDrf38H
         JXbQ==
X-Gm-Message-State: AB4q+uFUwOzyJ5BZ/KjLWj1dl0HDI8LX9u7Wla+uIywqh6aGs4+ciSc1
	KSul0oIdm7f1Q5SVRFwSspyg/8p2/wXyce8Mtz6P5QcFng3WWZ5XePz0YsLUyPPTiq5Z
X-Gm-Gg: AZFdTZeOCCXeXlu61r1x7KiXInt4txbbuSH2Hc/APGyT2P+ILfFXJUjifShPXeb8psu
	U6AD9OktTlOepG/TcB9plArwTmkOlfdLur0jaGKYKtaGdY9bbbiQy/YznhaFkuFw5BMmY5AzWvD
	QIUT9QQXIGUlLJDZCCEIP8K9GQYzadf2oxHIQq/9bIFOSptObh4NpgKdS+P+/wmKnEP5J1nfRmv
	e0nYkqWW8Jyh4N22EBugOL/RDfkGOxBb7FqLiZ63KX5WuEGHHOGGnD4pCn8JOq50Mg9aIKVqUwj
	rhy2bZFxjemylwX6jjWWSw04K31yhe/JOh7tcVRvknnn4QVNs6qk91qbRRE6dLB9svqG4atOdKS
	GIBRGbkq5PGkr20/W/SiniLrE3KDIEHeOo7jZOwJlkEjPP+Okb3Ge63fSyOHJnyvR4kQtNDCfLo
	oW8C3T4t6T4SpOXYCwmF8etmluHL4SSdv6hba4vMo93ZkbZ8cBODer6NJwfpPxeOKEMCg3LGjGr
	a9dSwa1BRIemE2SejqFSa2WujH21n8IAI30T62KVEMgpsI/E9QCUkwRBCZeAHOd0d8Bs7iO6met
	kGrN5HX1vkqalXpYLfT/KYI+yNa/iOMJ8xpVxuSZ+h+ovXOAuQ6QiDlqeWpf0CIhxI7oBb//AQB
	jR38EIMfKZtnaiYbtf6BxGhDLH8dM3eEnFax+aEd5ygGdnKcQKmBF
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr9952016a91.10.1798228673878;
        Fri, 25 Dec 2026 11:57:53 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm26200816a91.3.2026.12.25.11.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:57:53 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 21:57:53 +0200
Message-ID: <1798228673.8272-1-zeroxjacks@gmail.com>
In-Reply-To: <sashiko-outbox-288403@kernel.org>
References: <1798221552.1609-1-zeroxjacks@gmail.com> <1798223150.9685-1-zeroxjacks@gmail.com> <sashiko-outbox-288403@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.  Answers in the same order, with what was actually
run.  Testing was on 7.4 with this patch applied, UML under KASAN.

The patch no longer reads tpg->gadget_connect at all: it detaches
unconditionally, because usbg_detach() is a no-op when nothing is bound.
That matters for the first item below.

1. Double unregister of g_target after enable then disable

The second unregister does not happen.  unregister_gadget() opens with

	if (!gi->composite.gadget_driver.udc_name)
		return -ENODEV;

(drivers/usb/gadget/configfs.c:256), and after a successful
usb_gadget_unregister_driver() it frees udc_name and sets it to NULL
(configfs.c:262-265).  Once the enable=0 store has unbound the gadget, the
call from usbg_drop_tpg() finds no UDC, returns -ENODEV, and never reaches
g_target.

Two runs:
 - enable=1, bind, enable=0, rmdir tpgt_1.  One USB disconnect, at the
   disable, none at the rmdir.  No WARN, no BUG, no KASAN report.
 - enable=1, bind, then unbind the UDC by hand so the gadget is left bound
   from the tpg's point of view, then rmdir tpgt_1.  This is the case where
   usbg_drop_tpg() does call usbg_detach().  One disconnect in total, no
   second one, UDC left empty, no report.

2. Inactive tpg unbinding the active gadget

For an inactive tpg it does not happen, and you are right that it should
not: printer.0 bound, tcm.0 holding a tpg that was never enabled and never
linked, rmdir tpgt_1 left the gadget fully bound.  UDC unchanged, both
function nodes present, printer still usable.

It is true for an enabled tpg, and the commit message should have said so.
printer.0 and tcm.0 both linked and the tpg enabled, rmdir tpgt_1 takes the
whole gadget down, printer included.  That is not new with this patch:
enable=0 does exactly the same today through usbg_enable_tpg() ->
usbg_detach() -> tcm_unregister_callback() -> unregister_gadget_item(), and
unlinking any function from a bound configuration does it too, see
config_usb_cfg_unlink() at configfs.c:496-505 and the comment above it.
composite has no per-function unbind, so detaching only f_tcm would be a new
capability, not a fix, and the alternative to detaching here is the
use-after-free described in the commit message.  v3 states the whole-gadget
effect explicitly instead of leaving it implied.

3. Detach before nexus and workqueue teardown

Did not reproduce.  Real SCSI traffic through the gadget: rd_mcp ramdisk,
LUN linked, host side /dev/sda with a child doing back-to-back 512-byte
preads, then unlink the LUN, rmdir lun_0 and rmdir tpgt_1 while the loop
was running.  The reader failed with EIO, which is the correct outcome when
its LUN is removed.  No KASAN, no BUG, no WARNING, kernel still alive three
seconds later.

That run does not close the window you describe, and I am not claiming it
does: the reader is synchronous, so one command was in flight at the instant
of the rmdir rather than a queue, and the guest is uniprocessor, so an
interleaving that needs a second CPU cannot be shown there.  What the
ordering does give is that the detach runs the function's unbind path before
the tpg is torn down: tcm_unbind() calls tcm_cancel_delayed_set_alt_sync()
and tcm_cleanup_old_alt() (f_tcm.c:2730), and destroy_workqueue() follows in
usbg_drop_tpg().  If you see a specific interleaving that survives that, I
would like the sequence and will test it.

Ibrahim

