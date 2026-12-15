Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343671;
	b=VFIkeigA0s4lLrhK73QQOOEVcFXecF/1brzngokXMHInyNAKmE5J0axS8m5Wev+S04/S
	 2Us8gpNPc1KTYg4KoDwD8omx+5xNDp0f7bOQO34zFg61NOMamw0RDbP4mZzXNeCl2bFFo
	 DqCzLfc3x6k0OwsseZ/JGiCCgBRUr5zqgSpFden4yemTSkuHh6xNW7UyxmlhMiWdMHIkk
	 cKuPAte0DS4gUfXxftERz4nreSwPmFWlY8y+6o+MozNYe0NpIgV00mVKj/LBilptxipuJ
	 W3uNvB424L5mgkUfvkK0/b9skk5t2UfdVlFXTcVMmYjyUd72GWQq3zKyuB1ScbLyJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343671;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=0a/svrZhIXEuQyXHTs77tJKLPWUZHNJFKdu+SfQt7Ww=;
	b=KBIwcLcR5H/KUUoqrnvzl/Vw0+zfajx0lINnAyGWMqHDjXxGkBwc5Ik6Yac2jEryvbiD
	 YdtsCU665dZNa7bJBON5KEurmLUmDwBjYa5wMRcfbGF1I7on3vvJ87PiR80Q0zFyO1xG4
	 mlvHiNezeDvcy+FEEuxovCdwRXc6lNEpb1r2plKw7AO04R9agVishLILb3x20YS95Vjnk
	 MfcQA2S6qu0hOXVvZ50NK2cwJR1L+1bMRfKedWs8ly5qXzJ10KOoxKBnyjHXfuG3dx6o2
	 9KwRMP96pV4IPUKdgN2HCjhQRf4u761EtHCjkIjLdD4QpGKbfMlJTmx1vzfn3Irfydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=O0cQLV3j;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=866wh7+J;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gww3ohvI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q9ZS0hQG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABD4606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=O0cQLV3j;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=866wh7+J;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gww3ohvI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q9ZS0hQG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 112FD2237A;
	Tue, 15 Dec 2026 14:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797343666; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0a/svrZhIXEuQyXHTs77tJKLPWUZHNJFKdu+SfQt7Ww=;
	b=O0cQLV3jlJj1YEFmRwzZRE8l5Zi/eQpWo3c7JsKoOd9hOYJHowneBTIhLqcYCngPPvTTwp
	+xk9dZPVNqJlxO5czrdPI21324wFaO5fZCk03qHdDRiiQk/xl53tOLnQF44Ld25Y9+gLqD
	7+hffGjA6kjXFND6wYBAG2N5bldv2O0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797343666;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0a/svrZhIXEuQyXHTs77tJKLPWUZHNJFKdu+SfQt7Ww=;
	b=866wh7+JafTnuPutnNw3M5rih5kNU/J99pzjPWMmf7iEe500Yt3TewLH4AWkHUQgx9G5Cc
	8VnfeltCKD1Lg2Bw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797343665; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0a/svrZhIXEuQyXHTs77tJKLPWUZHNJFKdu+SfQt7Ww=;
	b=gww3ohvI7rUogEkiq/Nv/F4dgr1tyMNAkHI4VSTH8zwsd6ynoA1uMrnvZ5GGlC5vn24J5m
	rq57MycBWjQsA84tzup/AK6zPWfLKpNvNUgvw0Uah0sm7b2EUwPHv7goHfreJX3riygokm
	aqen/VSWHWvFVEKeRH8/VQnhvyWDLVA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797343665;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0a/svrZhIXEuQyXHTs77tJKLPWUZHNJFKdu+SfQt7Ww=;
	b=Q9ZS0hQG5aCV8nuP1XW/imQAAybifVd8mYT2reA7JsIS5b/P1xBhPPzKblpNxv+Dl72CtY
	5ggFHUvuY8M4a2Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 98FDC13408;
	Tue, 15 Dec 2026 14:07:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7Dv8HrBJIWtkSAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 14:07:44 +0000
Date: Tue, 15 Dec 2026 15:07:40 +0100
Message-ID: <87ik0u3adv.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org,
	tiwai@suse.de,
	joshua.crofts1@gmail.com,
	skunkolee@gmail.com,
	christophe.jaillet@wanadoo.fr,
	x-professor@outlook.com,
	aichao@kylinos.cn,
	nogikh@google.com,
	linux-usb@vger.kernel.org,
	syzbot+ba7702afee9d7d1375f0@syzkaller.appspotmail.com
Subject: Re: [PATCH V2] usb: gadget: midi2: disable endpoints in the disable callback
In-Reply-To: <20261214214605.33307-1-trintaeoitogc@gmail.com>
References: <20261214214605.33307-1-trintaeoitogc@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,outlook.com,wanadoo.fr];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	TAGGED_RCPT(0.00)[ba7702afee9d7d1375f0];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[google.com,linuxfoundation.org,suse.de,gmail.com,wanadoo.fr,outlook.com,kylinos.cn,vger.kernel.org,syzkaller.appspotmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[appspotmail.com:email,suse.de:email,syzkaller.appspot.com:url,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Flag: NO
X-Spam-Level: 

On Mon, 14 Dec 2026 22:46:05 +0100,
Guilherme Giacomo Simoes wrote:
> 
> In dummy_hcd's find_endpoint(), this can end in a use-after-free at
> `if (ep->desc->bEndpointAddress == address)` because when a gadget is
> disabled, the function's USB endpoints are never disabled.
> 
> Fixes: 8b645922b223 ("usb: gadget: Add support for USB MIDI 2.0 function driver")
> Reported-by: syzbot+ba7702afee9d7d1375f0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=ba7702afee9d7d1375f0
> Signed-off-by: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>

Reviewed-by: Takashi Iwai <tiwai@suse.de>


thanks,

Takashi
