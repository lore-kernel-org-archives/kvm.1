Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011854;
	b=RKxN9bDxzEdDljsoNSDt5hJSZ66NdPZLK/0ANTa1UJDcRW5YvjlT5J4H28Yi+1osDKd7
	 gEF41IlQQQbmSzuiRJeYhqgbzLrCTyVvYcYI5qniu7TwLkp0lB3yfTSjKqFu7kvc89POd
	 biCAFsnAufWEpasfKTw7jHpV5EDHzeg6gVSSiBb2t4z89gZ99NfmuP5Impc+Q1ZPoCnqF
	 iPY4mvCWi21jEDNr95VKJI59/+Fbax5SJWpJyQhKQeLtdkr1O5tSBRvsu/6eTZPTl0q2e
	 ervmf+66YjzBZDg25fGlK42JZlosL8vl9X6uSAdTGdBiH0+i36ntUXSKC+CkfROSnYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011854;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2gsej3zG2INqTGZA2XVtj4mIvYO1VwYstoIqC17xt5M=;
	b=JjvHx8UQbILvGorDboqKNO3EvGzoxmKdx+ZXj4KDIPMZRUEACA9nPA+u4+t6edCe1Z5/
	 G7Z/PjgLZLBaXhL12pJNRjzu0wzY3xCfDIYSaZ2uZw5yF3cGyeCDaem6TQL3dXwGQwLnq
	 ztG89kSFy4GjyRI/szX4ZNQjq+TXZVNRDwYBV9n5bU3+L7ZzDyj+qnERYAe2yg9F7apsk
	 HhYK3WKdOyOxr1G3v9fX0qQSpwhKhFJF2bxVwp99u2aLVXv7O64OdRsnK77PK54c0+cYd
	 8TkO2seKi21ppkF/wlvQlGw01HUrFJMS1pNNXbqO36VO3Y3ues/0vcO3nb3RJdgxcGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b="Tm/4bQok";
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586EC606A329
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586EC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Tm/4bQok
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1797011840; x=1797271040;
	bh=2gsej3zG2INqTGZA2XVtj4mIvYO1VwYstoIqC17xt5M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Tm/4bQokjBsL4peQ0TASbEinqzX9v1QozgB7p1qSEXhG8xJ1eyy22rJhkHj8pm6MU
	 22TsWMN5GVHBdNHUm+kZWHUNlK/1onuYM8IqUu9jajM/eCdVC5InMPwtuNS3tlV+0o
	 AEhb6jepwYA5+0cAoj/ZibYsLLRL8ImjK4AkM7gTJDeEqg7H7lnyKLYDobZLQfndJT
	 aPn+SzKUgp2rp/8L2g+KDI436mwaJzZBHh8Ggp6SXp6MkWeQ/Z2PEPxLJrMV4syAgc
	 b+tK0ME3p4m4MaolSzMIuMmwNIlJrOMqIA3P+6idN5GWc9PB+roXcdo+OfzgLNrokR
	 5OItuTvnSzejw==
X-Pm-Submission-Id: 4jmHMv5yRJz1DFF7
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: Panayotis Katsaloulis <panayotis@panayotis.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	Jon Kohler <jon@nutanix.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: nVMX: Windows 11 with nested Hyper-V fails to boot when MBEC is exposed to L1 (7.2)
Date: Fri, 11 Dec 2026 18:56:54 +0100
Message-ID: <20261211175655.101-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <227b820546d234e33aa49d40a6a5b293@panayotis.com>
References: <58dcd595e3187d335e103a042d196cb7@panayotis.com> <20261206222432.2490-1-dennis@reusswig.codes> <227b820546d234e33aa49d40a6a5b293@panayotis.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Panayotis,

I can reproduce the hv-evmcs=off problem here (i7-13700K, Windows 11
26200 with VBS and HVCI, 15 minutes of CPU and disk load per run).  On
my machine it boots, but stalls under load: SSH probes into the guest
take up to 250-300 seconds.

It is not caused by my series: kvm-x86/next without it stalls the same
way (with cet-ss=off,cet-ibt=off, since without the series Windows does
not boot with CET and hv-evmcs off).

It shows up when Windows uses APIC virtualization for its guests
(Win32_DeviceGuard AvailableSecurityProperties contains 8).  In my runs
Windows does that only with hv-evmcs off, presumably because eVMCS v1
has no fields for posted interrupts, and only with MBEC: with
vmx-mbec=off, property 8 is gone too, which is why vmx-mbec=off avoids
it.  With -vmx-apicv-vid,-vmx-apicv-register there is no stall either.

With Maxim's nested posted interrupt series the stall went away in 2 of
2 runs:

https://lore.kernel.org/kvm/20261125155819.408795-1-mlevitsk@redhat.com/

Patch 1 alone was not enough.  Patches 2-5 need small context fixups
on kvm-x86/next.  What I tested is my series as it will be in v3 (v2
plus fixes for issues Sashiko found in v2) with Maxim's series on top;
I can push that as a branch if it's easier for you.

Could you try that branch with hv-evmcs off?

Thanks,
Dennis
